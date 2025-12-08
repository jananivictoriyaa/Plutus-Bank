import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String account_no = request.getParameter("account_no");

        if (email == null || account_no == null || email.isEmpty() || account_no.isEmpty()) {
            response.sendRedirect("Forgot-password.jsp?error=empty");
            return;
        }

        try {
            // Database connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Banking", "root", "Jan2006");

            // Query to check email and account number
            String query = "SELECT * FROM users WHERE email = ? AND account_no = ?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, email);
            stmt.setString(2, account_no);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                // Valid account, redirect to Reset-password.jsp
                HttpSession session = request.getSession();
                session.setAttribute("email", email);
                response.sendRedirect("Reset-Password.jsp");
            } else {
                // Invalid account
                response.sendRedirect("Forgot-password.jsp?error=invalid");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Forgot-password.jsp?error=db");
        }
    }
}
