import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Random;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegistrationServlet")
public class RegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database credentials
    private static final String DB_URL = "jdbc:mysql://localhost:3306/Banking";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Jan2006";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        double minimalBalance = Double.parseDouble(request.getParameter("minimalBalance"));

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to database
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Check if email already exists
            if (isEmailExists(conn, email)) {
                response.sendRedirect("Sign-up.jsp?error=emailExists");
                return;
            }

            // Generate unique 6-digit account number as an integer
            int accountNumber = generateUniqueAccountNumber(conn);

            // Insert data into the database
            String sql = "INSERT INTO users (name, email, password, age, gender, minimal_balance, account_no) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?)";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, password);
            stmt.setInt(4, age);
            stmt.setString(5, gender);
            stmt.setDouble(6, minimalBalance);
            stmt.setInt(7, accountNumber);

            int rowsInserted = stmt.executeUpdate();

            if (rowsInserted > 0) {
                response.sendRedirect("Sign-in.jsp?success=registrationSuccess");
            } else {
                response.sendRedirect("Sign-up.jsp?error=registrationFailed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Sign-up.jsp?error=registrationFailed");
        } finally {
            // Close resources
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    // Check if email already exists
    private boolean isEmailExists(Connection conn, String email) throws SQLException {
        String sql = "SELECT email FROM users WHERE email = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next(); // Return true if email exists
            }
        }
    }

    // Generate a unique 6-digit account number
    private int generateUniqueAccountNumber(Connection conn) throws SQLException {
        int accountNumber;
        Random random = new Random();
        boolean isUnique;

        do {
            accountNumber = 100000 + random.nextInt(900000);
            isUnique = isAccountNumberUnique(conn, accountNumber);
        } while (!isUnique);

        return accountNumber;
    }

    // Check if account number is unique
    private boolean isAccountNumberUnique(Connection conn, int accountNumber) throws SQLException {
        String sql = "SELECT account_no FROM users WHERE account_no = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, accountNumber);
            try (ResultSet rs = stmt.executeQuery()) {
                return !rs.next(); // Return true if account number is unique
            }
        }
    }
}
