import java.io.IOException;
import java.sql.*;
import com.plutus.DatabaseConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoanServlet")
public class LoanServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get session without creating a new one
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("account_no") == null) {
            response.sendRedirect("Sign-in.jsp?error=sessionExpired");
            return;
        }

        Integer accountNo = (Integer) session.getAttribute("account_no");

        try {
            // Get and validate form inputs
            String loanType = request.getParameter("loan_type");
            double loanAmount = Double.parseDouble(request.getParameter("loan_amt"));
            double interestRate = Double.parseDouble(request.getParameter("interest_rate"));
            int tenure = Integer.parseInt(request.getParameter("tenure"));

            try (Connection conn = DatabaseConfig.getConnection()) {

                // Step 1: Check for existing accepted loan
                String checkQuery = "SELECT COUNT(*) FROM loans WHERE account_no = ? AND status = 'Accepted'";
                try (PreparedStatement checkStmt = conn.prepareStatement(checkQuery)) {
                    checkStmt.setInt(1, accountNo);
                    ResultSet rs = checkStmt.executeQuery();
                    rs.next();
                    int activeLoanCount = rs.getInt(1);
                    rs.close();

                    if (activeLoanCount > 0) {
                        response.sendRedirect("Loan.jsp?error=activeLoanExists");
                        return;
                    }
                }

                // Step 2: Insert new loan application
                String insertQuery = "INSERT INTO loans (account_no, loan_type, amount, interest_rate, tenure, status, applying_date) VALUES (?, ?, ?, ?, ?, 'Pending', CURDATE())";
                try (PreparedStatement insertStmt = conn.prepareStatement(insertQuery)) {
                    insertStmt.setInt(1, accountNo);
                    insertStmt.setString(2, loanType);
                    insertStmt.setDouble(3, loanAmount);
                    insertStmt.setDouble(4, interestRate);
                    insertStmt.setInt(5, tenure);

                    int rowsInserted = insertStmt.executeUpdate();
                    if (rowsInserted > 0) {
                        response.sendRedirect("Loan.jsp?msg=Loan application submitted successfully");
                    } else {
                        response.sendRedirect("Loan.jsp?error=loanInsertFailed");
                    }
                }
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("Loan.jsp?error=invalidInput");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Loan.jsp?error=databaseError");
        }
    }
}
