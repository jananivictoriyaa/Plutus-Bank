<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("account_no") == null) {
        response.sendRedirect("Sign-in.jsp?error=sessionExpired");
        return;
    }

    Integer accountNo = (Integer) sessionObj.getAttribute("account_no");
    String fullName = (sessionObj.getAttribute("fullName") != null)
                      ? sessionObj.getAttribute("fullName").toString()
                      : "User";

    String DB_URL = "jdbc:mysql://localhost:3306/Banking";
    String DB_USER = "root";
    String DB_PASSWORD = "Jan2006";

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
    String errorMessage = null;

    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(new Locale("en", "IN"));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Transaction History - Plutus Bank</title>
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

        .user-info {
            text-align: center;
            font-weight: bold;
            margin: 15px 0;
            font-size: 16px;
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

        .error-message {
            color: red;
            text-align: center;
            font-weight: bold;
            margin-top: 15px;
        }
    </style>
</head>
<body>

<div class="header-container">
    <h1>Plutus Bank</h1>
</div>

<div class="container">
    <h2>Transaction History</h2>
    <div class="user-info">
        User: <%= fullName %> | Account No: <%= accountNo %>
    </div>

    <table>
        <thead>
            <tr>
                <th>S.No</th>
                <th>Date</th>
                <th>Receiver Name</th>
                <th>Receiver Account</th>
                <th>Amount</th>
            </tr>
        </thead>
        <tbody>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

                String transactionSql = 
                	    "SELECT ft.transfer_date, ft.receiver_accno, u.name AS receiver_name, ft.transfer_amt " +
                	    "FROM fund_transfer ft " +
                	    "JOIN users u ON ft.receiver_accno = u.account_no " +
                	    "WHERE ft.sender_accno = ? " +
                	    "ORDER BY ft.transfer_date DESC";
                stmt = conn.prepareStatement(transactionSql);
                stmt.setInt(1, accountNo);
                rs = stmt.executeQuery();

                int count = 1;
                boolean hasRecords = false;

                while (rs.next()) {
                    hasRecords = true;
        %>
                    <tr>
                        <td><%= count++ %></td>
                        <td><%= rs.getTimestamp("transfer_date") %></td>
						<td><%= rs.getString("receiver_name") %></td>
						<td><%= rs.getInt("receiver_accno") %></td>
                        <td><%= currencyFormat.format(rs.getDouble("transfer_amt")) %></td>
                    </tr>
        <%
                }

                if (!hasRecords) {
        %>
                    <tr>
                        <td colspan="4">No transaction records found.</td>
                    </tr>
        <%
                }

            } catch (Exception e) {
                errorMessage = "Error: " + e.getMessage();
        %>
                <tr>
                    <td colspan="4" class="error-message"><%= errorMessage %></td>
                </tr>
        <%
            } finally {
                try { if (rs != null) rs.close(); } catch (SQLException e) {}
                try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
                try { if (conn != null) conn.close(); } catch (SQLException e) {}
            }
        %>
        </tbody>
    </table>

    <div class="back-link">
        <a href="Dashboard.jsp">Back to Dashboard</a>
    </div>
</div>

</body>
</html>
