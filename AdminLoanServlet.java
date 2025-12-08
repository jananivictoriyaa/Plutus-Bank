import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminLoanServlet")
public class AdminLoanServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	// Database credentials
    private static final String DB_URL = "jdbc:mysql://localhost:3306/banking";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Jan2006";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get loan ID and action (accept/reject)
        String action = request.getParameter("action");
        int loanId = Integer.parseInt(request.getParameter("loan_id"));

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Update loan status based on action
            String sql = "UPDATE loans SET status = ? WHERE loan_id = ?";
            pstmt = conn.prepareStatement(sql);

            if ("accept".equals(action)) {
                pstmt.setString(1, "Accepted");
            } else if ("reject".equals(action)) {
                pstmt.setString(1, "Rejected");
            }

            pstmt.setInt(2, loanId);
            int rowsUpdated = pstmt.executeUpdate();

            if (rowsUpdated > 0) {
                response.sendRedirect("AdminLoanReview.jsp?msg=Loan status updated successfully");
            } else {
                response.sendRedirect("AdminLoanReview.jsp?error=Error updating loan status");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminLoanReview.jsp?error=Database error occurred");
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
    }
}
