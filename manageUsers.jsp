<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("user");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("Sign-in.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Users - Plutus Bank</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            margin: 0;
        }

        .header-container {
            background-color: coral;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 0 10px rgba(255, 182, 193, 0.6);
        }

        .header-container h1 {
            color: white;
            margin: 0;
            font-size: 48px;
            font-family: 'Montserrat', sans-serif;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.2);
        }

        .container {
            width: 80%;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.3);
        }

        h2 {
            text-align: center;
            color: #05acf4;
            font-size: 28px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: coral;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .action-links a {
            color: coral;
            text-decoration: none;
            font-weight: bold;
            margin-right: 10px;
        }

        .action-links a:hover {
            color: #05acf4;
        }

        .error-message {
            color: red;
            text-align: center;
            font-weight: bold;
            margin-top: 15px;
        }

        .back-link {
            text-align: center;
            margin-top: 20px;
        }

        .back-link a {
            color: coral;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link a:hover {
            color: #05acf4;
        }
    </style>
</head>
<body>

<div class="header-container">
    <h1>Plutus Bank</h1>
</div>

<div class="container">
    <h2>Manage Users</h2>

    <table>
        <tr>
            <th>Account No</th>
            <th>Full Name</th>
            <th>Email</th>
            <th>Current Balance</th>
        </tr>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Banking", "root", "Jan2006");

        String sql = "SELECT account_no, name, email, balance FROM users";
        ps = conn.prepareStatement(sql);
        rs = ps.executeQuery();

        while (rs.next()) {
%>
        <tr>
            <td><%= rs.getInt("account_no") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("balance") %></td>
            
        </tr>
<%
        }
    } catch (Exception e) {
%>
        <tr>
            <td colspan="5" class="error-message">Error: <%= e.getMessage() %></td>
        </tr>
<%
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (conn != null) conn.close();
    }
%>
    </table>

    <div class="back-link">
        <a href="Admin_Dashboard.jsp">Back to Dashboard</a>
    </div>
</div>

</body>
</html>
