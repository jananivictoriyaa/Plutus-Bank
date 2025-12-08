<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Plutus Bank</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }

        .header {
            background-color: coral;
            color: white;
            text-align: center;
            padding: 20px 0;
            font-size: 24px;
        }

        .nav-bar {
            display: flex;
            justify-content: space-around;
            background-color: coral;
            padding: 15px 0;
        }

        .nav-bar a {
            color: white;
            text-decoration: none;
            font-size: 18px;
            padding: 10px 20px;
            border-radius: 8px;
        }

        .nav-bar a:hover {
            background-color: #05acf4;
        }

        .container {
            width: 50%;
            margin: 50px auto;
            background: white;
            padding: 20px;
            box-shadow: 0px 0px 10px gray;
            border-radius: 10px;
            text-align: center;
        }

        h1 {
            color: #004080;
        }

        .btn {
            display: block;
            width: 80%;
            padding: 10px;
            margin: 10px auto;
            background-color: #05acf4;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 18px;
            text-decoration: none;
            text-align: center;
        }

        .btn:hover {
            background-color: coral;
        }

        .footer {
            text-align: center;
            margin-top: 20px;
            padding: 10px;
            background-color: coral;
            color: white;
            font-size: 14px;
        }
    </style>
</head>
<body>

    <div class="header">
        <strong>Plutus Bank - Dashboard</strong>
    </div>

    

    <%
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("Sign-in.jsp?error=sessionExpired");
            return;
        }

        String fullName = (String) session.getAttribute("fullName");
        String accountNo = String.valueOf(session.getAttribute("account_no")); // ✅ Fixed session attribute name
    %>

    <div class="container">
        <h1>Welcome, <%= fullName %>!</h1>
        <p>Your Account Number: <b><%= accountNo %></b></p>
        <p>Select an option below:</p>


		<a href="Deposit.jsp" class="btn">Deposit</a>
		 <a href="TransferFund.jsp" class="btn">Fund Transfer</a>
        <a href="TransactionHistory.jsp" class="btn">Transaction History</a>
        <a href="Loan.jsp" class="btn">Loan</a>
      	 <a href="MyProfileServlet" class="btn">My Profile</a>
        <a href="Services.jsp" class="btn">Services</a>
        <a href="AboutUs.jsp" class="btn">About Us</a>
        <a href="Logout.jsp" class="btn">Logout</a>
    </div>

    <div class="footer">
        &copy; 2025 Plutus Bank. All rights reserved.
    </div>

</body>
</html>
