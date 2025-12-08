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

@WebServlet("/MyProfileServlet")
public class MyProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/Banking";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "Jan2006"; // Update if needed

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("account_no") == null) {
            response.sendRedirect("Sign-in.jsp?error=sessionExpired");
            return;
        }

        Integer accountNo = (Integer) session.getAttribute("account_no");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String sql = "SELECT name, email, account_no, minimal_balance, balance, age, gender FROM users WHERE account_no = ?";

            try (
                Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                PreparedStatement stmt = conn.prepareStatement(sql)
            ) {
                stmt.setInt(1, accountNo);

                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        // Store values in session (for use in MyProfile.jsp)
                        session.setAttribute("fullName", rs.getString("name"));
                        session.setAttribute("email", rs.getString("email"));
                        session.setAttribute("accountNo", String.valueOf(rs.getInt("account_no")));
                        session.setAttribute("minimal_balance", rs.getDouble("minimal_balance"));
                        session.setAttribute("balance", rs.getDouble("balance"));
                        session.setAttribute("age", rs.getInt("age"));
                        session.setAttribute("gender", rs.getString("gender"));

                        response.sendRedirect("MyProfile.jsp");
                    } else {
                        response.sendRedirect("Dashboard.jsp?error=userNotFound");
                    }
                }
            }

        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("Dashboard.jsp?error=driverError");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Dashboard.jsp?error=serverError");
        }
    }
}
