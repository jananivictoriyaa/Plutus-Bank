import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import com.plutus.DatabaseConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form parameters
        String email = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Check if newPassword and confirmPassword match
        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("Reset-password.jsp?error=nomatch");
            return;
        }

        // Update password in the database
        boolean isUpdated = resetPassword(email, newPassword);

        // Redirect based on result
        if (isUpdated) {
            response.sendRedirect("Sign-in.jsp?success=updated");
        } else {
            response.sendRedirect("Reset-password.jsp?error=updatefailed");
        }
    }

    // Method to update the password in the database
    private boolean resetPassword(String email, String newPassword) {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean isUpdated = false;

        try {
            conn = DatabaseConfig.getConnection();

            // SQL query to update password
            String sql = "UPDATE users SET password = ? WHERE email = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, newPassword);
            stmt.setString(2, email);

            // Execute the update
            int rowsAffected = stmt.executeUpdate();
            if (rowsAffected > 0) {
                isUpdated = true;
            }
        } catch (Exception e) {
            e.printStackTrace(); // Log error for debugging
        } finally {
            // Close resources
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return isUpdated;
    }
}
