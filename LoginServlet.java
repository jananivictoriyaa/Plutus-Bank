import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database credentials
    private static final String DB_URL = "jdbc:mysql://localhost:3306/Banking";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Jan2006";

    // Admin credentials
    private static final String ADMIN_EMAIL = "plutusbank@gmail.com";
    private static final String ADMIN_PASSWORD = "123456";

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
        return ADMIN_EMAIL.equals(email) && ADMIN_PASSWORD.equals(password);
    }

    private boolean validateUser(String email, String password, HttpServletRequest request) {
        boolean isValid = false;

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver loaded successfully");

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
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
