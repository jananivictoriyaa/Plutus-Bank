<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="java.sql.*" %>

<%
    HttpSession sessionObj = request.getSession(false);

    if (sessionObj == null || sessionObj.getAttribute("user") == null || 
        !sessionObj.getAttribute("user").equals("user") || 
        sessionObj.getAttribute("account_no") == null) {
        response.sendRedirect("Sign-in.jsp?error=sessionExpired");
        return;
    }

    int accountNo = (Integer) sessionObj.getAttribute("account_no");
    String fullName = sessionObj.getAttribute("fullName") != null ? 
                      sessionObj.getAttribute("fullName").toString() : "User";

    double balance = 0.0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/Banking", "root", "Jan2006");

        PreparedStatement ps = con.prepareStatement("SELECT balance FROM users WHERE account_no = ?");
        ps.setInt(1, accountNo);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            balance = rs.getDouble("balance");
        }

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    String error = request.getParameter("error");
    String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Plutus Bank - Deposit</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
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

        .deposit-container {
            width: 350px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.6);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #05acf4;
            font-family: 'Playfair Display', serif;
            font-size: 24px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
            color: #333;
        }

        input[type="number"] {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 8px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            width: 100%;
            background-color: coral;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }

        input[type="submit"]:hover {
            background-color: #05acf4;
        }

        .back-to-dashboard {
            text-align: right;
            margin-top: 10px;
        }

        .back-to-dashboard a {
            color: coral;
            text-decoration: none;
        }

        .back-to-dashboard a:hover {
            color: #05acf4;
        }

        .error {
            color: red;
            text-align: center;
            margin-bottom: 10px;
        }

        .success {
            color: green;
            text-align: center;
            margin-bottom: 10px;
        }

        .info {
            text-align: center;
            margin-bottom: 25px;
            color: #444;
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

    <div class="header-container">
        <h1>Plutus Bank</h1>
    </div>

    <div class="deposit-container">
        <h2>Deposit Funds</h2>

        <% if (error != null) { %>
            <div class="error"><%= error %></div>
        <% } else if (success != null) { %>
            <div class="success"><%= success %></div>
        <% } %>

        <div class="info">
            <p><strong>Name:</strong> <%= fullName %></p>
            <p><strong>Account No:</strong> <%= accountNo %></p>
         </div>

        <form action="DepositServlet" method="post">
            <div class="form-group">
                <label for="amount">Amount (INR)</label>
                <input type="number" id="amount" name="amount" step="0.01" min="1" required>
            </div>
            <input type="submit" value="Deposit">
        </form>

        <div class="back-to-dashboard">
            <a href="Dashboard.jsp">← Back to Dashboard</a>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
    </footer>

</body>
</html>
