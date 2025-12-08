<%-- 
    Document   : Admin_Dashboard
    Created on : 20 Mar 2025, 9:52:09 am
    Author     : Dell
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Plutus Bank</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .header {
            background-color:coral;
            color: white;
            text-align: center;
            padding: 20px 0;
            font-size: 24px;
        }
        .container {
            width: 50%;
            margin: auto;
            background: white;
            padding: 20px;
            box-shadow: 0px 0px 10px gray;
            margin-top: 50px;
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
            background-color:coral;
            color: white;
            font-size: 14px;
        }
    </style>
</head>
<body>

    <div class="header">
        <strong>Plutus Bank - Admin Dashboard</strong>
    </div>

    <div class="container">
        <h1>Welcome, Admin!</h1>
        <p>Select an option to manage the system:</p>
        <a href="AdminLoanReview.jsp" class="btn">Loan</a>
        <a href ="manageUsers.jsp" class= "btn">manage user</a>
        <a href="Admin_Profile.jsp" class="btn">Admin Profile</a>
        <a href="Admin_Logout.jsp" class="btn">Logout</a>
    </div>

    <div class="footer">
        &copy; 2025 Plutus Bank. All rights reserved.
    </div>

</body>
</html>
