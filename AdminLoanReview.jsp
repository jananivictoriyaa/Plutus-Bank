<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Loan Approval</title>
    <style>
        /* Reused styles from Sign-in CSS */
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 0;
        }

        .header-container {
            background-color: coral;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 0 10px rgba(255, 182, 193, 0.6);
        }

        .header-container h1 {
            font-family: Montserrat, sans-serif;
            font-size: 48px;
            color: white;
            margin: 0;
        }

        .container {
            width: 80%;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.6);
        }

        h2 {
            text-align: center;
            color: #05acf4;
            font-family: playfair display;
            font-size: 28px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        .btn {
            padding: 8px 12px;
            text-decoration: none;
            border-radius: 8px;
            margin: 5px;
            display: inline-block;
        }

        .btn-accept {
            background-color: #28a745;
            color: white;
        }

        .btn-reject {
            background-color: #dc3545;
            color: white;
        }

        .btn:hover {
            opacity: 0.9;
        }

        footer {
            text-align: center;
            margin-top: 30px;
            padding: 10px;
            background-color: coral;
            box-shadow: 0 0 10px rgba(255, 182, 193, 0.6);
        }

        footer p {
            margin: 10px 0;
            color: white;
        }
    </style>
</head>
<body>

    <!-- Header Section -->
    <div class="header-container">
        <h1>Plutus Bank</h1>
    </div>

    <!-- Loan Review Section -->
    <div class="container">
        <h2>Admin - Loan Applications</h2>

        <%
            String DB_URL = "jdbc:mysql://localhost:3306/banking";
            String DB_USER = "root";
            String DB_PASSWORD = "Jan2006";
            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;

            try {
                // Load MySQL JDBC Driver
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

                // Get all pending loans
                String sql = "SELECT loan_id, account_no, loan_type, amount, interest_rate, tenure FROM loans WHERE status = 'Pending'";
                stmt = conn.prepareStatement(sql);
                rs = stmt.executeQuery();
        %>

        <table>
            <tr>
                <th>Loan ID</th>
                <th>Account No</th>
                <th>Loan Type</th>
                <th>Amount</th>
                <th>Interest Rate (%)</th>
                <th>Tenure (Years)</th>
                <th>Action</th>
            </tr>

            <% while (rs.next()) { %>
            <tr>
                <td><%= rs.getInt("loan_id") %></td>
                <td><%= rs.getInt("account_no") %></td>
                <td><%= rs.getString("loan_type") %></td>
                <td>&#8377;<%= rs.getDouble("amount") %></td>
                <td><%= rs.getDouble("interest_rate") %></td>
                <td><%= rs.getInt("tenure") %></td>
                <td>
                    <a href="AdminLoanServlet?action=accept&loan_id=<%= rs.getInt("loan_id") %>" class="btn btn-accept">Accept</a>
                    <a href="AdminLoanServlet?action=reject&loan_id=<%= rs.getInt("loan_id") %>" class="btn btn-reject">Reject</a>
                </td>
            </tr>
            <% } %>
        </table>

        <%
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
                if (stmt != null) try { stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        %>

        <div style="text-align: center; margin-top: 20px;">
            <a href="Admin_Dashboard.jsp" class="btn" style="background-color: #05acf4; color: white;">Back to Dashboard</a>
        </div>
    </div>

    <!-- Footer Section -->
    <footer>
        <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
    </footer>
</body>
</html>
