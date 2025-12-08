import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DepositServlet")
public class DepositServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/Banking";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Jan2006";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Session validation
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null || session.getAttribute("account_no") == null) {
            response.sendRedirect("Sign-in.jsp?error=sessionExpired");
            return;
        }

        // Get account number from session
        int accountNo = (Integer) session.getAttribute("account_no");

        // Get deposit amount from request
        String depositStr = request.getParameter("amount");

        try {
            double depositAmount = Double.parseDouble(depositStr);

            if (depositAmount <= 0) {
                response.sendRedirect("Deposit.jsp?error=Invalid+deposit+amount");
                return;
            }

            // Load JDBC driver and connect to DB
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {

                // Fetch current balance and minimal balance
                String fetchQuery = "SELECT balance, minimal_balance FROM users WHERE account_no = ?";
                try (PreparedStatement fetchStmt = conn.prepareStatement(fetchQuery)) {
                    fetchStmt.setInt(1, accountNo);
                    ResultSet rs = fetchStmt.executeQuery();

                    if (rs.next()) {
                        double currentBalance = rs.getDouble("balance");
                        double minBalance = rs.getDouble("minimal_balance");

                        // Add deposit amount + minimal balance
                        double newBalance = currentBalance + depositAmount + minBalance;

                        // Update balance
                        String updateQuery = "UPDATE users SET balance = ? WHERE account_no = ?";
                        try (PreparedStatement updateStmt = conn.prepareStatement(updateQuery)) {
                            updateStmt.setDouble(1, newBalance);
                            updateStmt.setInt(2, accountNo);

                            int rowsUpdated = updateStmt.executeUpdate();
                            if (rowsUpdated > 0) {
                                response.sendRedirect("Deposit.jsp?success=Amount+deposited+successfully");
                            } else {
                                response.sendRedirect("Deposit.jsp?error=Deposit+failed");
                            }
                        }

                    } else {
                        response.sendRedirect("Deposit.jsp?error=Account+not+found");
                    }
                }

            }
        } catch (NumberFormatException e) {
            response.sendRedirect("Deposit.jsp?error=Invalid+amount+format");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Deposit.jsp?error=Server+error+occurred");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("Deposit.jsp");
    }
}
