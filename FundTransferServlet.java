import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.RequestDispatcher;

@WebServlet("/FundTransferServlet")
public class FundTransferServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final double MIN_BALANCE = 1000.0;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("account_no") == null) {
            response.sendRedirect("Sign-in.jsp?error=sessionExpired");
            return;
        }

        int senderAccount = Integer.parseInt(session.getAttribute("account_no").toString());
        String receiverAccStr = request.getParameter("receiver_account");
        String transferAmountStr = request.getParameter("amount");

        if (receiverAccStr == null || transferAmountStr == null) {
            request.setAttribute("message", "❌ Missing form data.");
            forwardToPage(request, response);
            return;
        }

        int receiverAccount;
        double transferAmount;

        try {
            receiverAccount = Integer.parseInt(receiverAccStr.trim());
            transferAmount = Double.parseDouble(transferAmountStr.trim());
        } catch (NumberFormatException e) {
            request.setAttribute("message", "❌ Invalid account number or amount.");
            forwardToPage(request, response);
            return;
        }

        if (transferAmount <= 0) {
            request.setAttribute("message", "❌ Amount must be greater than 0.");
            forwardToPage(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Banking", "root", "Jan2006");
            conn.setAutoCommit(false);

            // Check if receiver exists
            String checkReceiver = "SELECT balance FROM users WHERE account_no = ?";
            stmt = conn.prepareStatement(checkReceiver);
            stmt.setInt(1, receiverAccount);
            rs = stmt.executeQuery();
            if (!rs.next()) {
                request.setAttribute("message", "❌ Receiver account not found.");
                conn.rollback();
                forwardToPage(request, response);
                return;
            }
            rs.close();
            stmt.close();

            // Get sender balance
            String checkSender = "SELECT balance FROM users WHERE account_no = ?";
            stmt = conn.prepareStatement(checkSender);
            stmt.setInt(1, senderAccount);
            rs = stmt.executeQuery();
            if (!rs.next()) {
                request.setAttribute("message", "❌ Sender account not found.");
                conn.rollback();
                forwardToPage(request, response);
                return;
            }

            double senderBalance = rs.getDouble("balance");
            rs.close();
            stmt.close();

            if (senderBalance - transferAmount < MIN_BALANCE) {
                request.setAttribute("message", "❌ Minimum balance of ₹" + MIN_BALANCE + " must be maintained after transfer.");
                conn.rollback();
                forwardToPage(request, response);
                return;
            }

            // Deduct from sender
            String deductSender = "UPDATE users SET balance = balance - ? WHERE account_no = ?";
            stmt = conn.prepareStatement(deductSender);
            stmt.setDouble(1, transferAmount);
            stmt.setInt(2, senderAccount);
            int senderUpdated = stmt.executeUpdate();
            stmt.close();

            if (senderUpdated == 0) {
                request.setAttribute("message", "❌ Failed to deduct from sender.");
                conn.rollback();
                forwardToPage(request, response);
                return;
            }

            // Add to receiver
            String addReceiver = "UPDATE users SET balance = balance + ? WHERE account_no = ?";
            stmt = conn.prepareStatement(addReceiver);
            stmt.setDouble(1, transferAmount);
            stmt.setInt(2, receiverAccount);
            int receiverUpdated = stmt.executeUpdate();
            stmt.close();

            if (receiverUpdated == 0) {
                request.setAttribute("message", "❌ Failed to credit receiver.");
                conn.rollback();
                forwardToPage(request, response);
                return;
            }

            // Insert transfer record
            String insertTransfer = "INSERT INTO fund_transfer (sender_accno, receiver_accno, transfer_amt, transfer_date) VALUES (?, ?, ?, ?)";
            stmt = conn.prepareStatement(insertTransfer);
            stmt.setInt(1, senderAccount);
            stmt.setInt(2, receiverAccount);
            stmt.setDouble(3, transferAmount);
            stmt.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
            stmt.executeUpdate();

            conn.commit();
            double updatedBalance = senderBalance - transferAmount;
            session.setAttribute("balance", updatedBalance);

            request.setAttribute("message", "✅ Transfer Successful!");
        } catch (Exception e) {
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            request.setAttribute("message", "❌ Error occurred: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }

        forwardToPage(request, response);
    }

    private void forwardToPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("TransferFund.jsp");
        rd.forward(request, response);
    }
}
