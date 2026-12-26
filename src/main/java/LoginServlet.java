import java.io.IOException;
import java.sql.*;
import com.plutus.DatabaseConfig;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            response.sendRedirect("Sign-in.jsp?error=invalid");
            return;
        }

        // Admin login
        if (isAdmin(email, password)) {
            HttpSession session = request.getSession();
            session.setAttribute("user", "admin");
            session.setAttribute("fullName", "Admin");
            response.sendRedirect("Admin_Dashboard.jsp");
            return;
        }

        // User login
        if (validateUser(email, password, request)) {
            response.sendRedirect("Dashboard.jsp");
        } else {
            response.sendRedirect("Sign-in.jsp?error=invalid");
        }
    }

    private boolean isAdmin(String email, String password) {
        return DatabaseConfig.getAdminEmail().equals(email)
            && DatabaseConfig.getAdminPassword().equals(password);
    }

    private boolean validateUser(String email, String password, HttpServletRequest request) {
        boolean isValid = false;

        try {
            try (Connection conn = DatabaseConfig.getConnection();
                 PreparedStatement stmt = conn.prepareStatement("SELECT * FROM users WHERE email=? AND password=?")) {

                System.out.println("Connected to database");

                stmt.setString(1, email);
                stmt.setString(2, password);

                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        isValid = true;
                        HttpSession session = request.getSession();

                        // Set session attributes
                        session.setAttribute("user", "user");
                        session.setAttribute("email", email);
                        session.setAttribute("fullName", rs.getString("name"));
                        session.setAttribute("account_no", rs.getInt("account_no"));
                        session.setAttribute("balance", rs.getDouble("balance"));
                        session.setAttribute("minimal_balance", rs.getDouble("minimal_balance"));
                        session.setAttribute("age", rs.getInt("age"));
                        session.setAttribute("gender", rs.getString("gender"));

                        // Optional: session timeout
                        session.setMaxInactiveInterval(30 * 60); // 30 mins

                        System.out.println("User login successful: " + email);
                    } else {
                        System.out.println("No matching user found for: " + email);
                    }
                }
            }

        } catch (Exception e) {
            System.out.println("Error during login:");
            e.printStackTrace();
        }

        return isValid;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("Sign-in.jsp");
    }
}
