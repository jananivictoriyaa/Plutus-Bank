<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>

<%
    if (session == null || session.getAttribute("accountNo") == null) {
        response.sendRedirect("Sign-in.jsp?error=sessionExpired");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
    String email = (String) session.getAttribute("email");
    String accountNo = (String) session.getAttribute("accountNo");
    Double minimalBalance = (Double) session.getAttribute("minimal_balance");
    Double balance = (Double) session.getAttribute("balance");
    Integer age = (Integer) session.getAttribute("age");
    String gender = (String) session.getAttribute("gender");

    // Fallbacks
    fullName = (fullName != null) ? fullName : "N/A";
    email = (email != null) ? email : "N/A";
    accountNo = (accountNo != null) ? accountNo : "N/A";
    minimalBalance = (minimalBalance != null) ? minimalBalance : 0.0;
    balance = (balance != null) ? balance : 0.0;
    age = (age != null) ? age : 0;
    gender = (gender != null) ? gender : "N/A";

    NumberFormat formatter = NumberFormat.getCurrencyInstance(new Locale("en", "IN"));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile - Plutus Bank</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }
        .header {
            background-color: coral;
            color: white;
            text-align: center;
            padding: 20px 0;
            font-size: 24px;
        }
        .container {
            width: 90%;
            max-width: 600px;
            margin: 50px auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px gray;
        }
        h1 {
            color: coral;
            text-align: center;
        }
        .profile-info {
            text-align: left;
            margin-top: 20px;
        }
        .profile-info label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
            color: #05acf4;
        }
        .profile-info span {
            display: block;
            margin-bottom: 10px;
            font-size: 16px;
            color: #333;
        }
        .btn-container {
            text-align: center;
            margin-top: 20px;
        }
        .btn {
            padding: 10px 20px;
            background-color: #05acf4;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            text-decoration: none;
            margin: 0 10px;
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
    <strong>Plutus Bank - My Profile</strong>
</div>

<div class="container">
    <h1>My Profile</h1>

    <div class="profile-info">
        <label>Full Name:</label>
        <span><%= fullName %></span>

        <label>Email:</label>
        <span><%= email %></span>

        <label>Account Number:</label>
        <span><%= accountNo %></span>

        <label>Gender:</label>
        <span><%= gender %></span>

        <label>Age:</label>
        <span><%= age %></span>

        <label>Current Balance:</label>
        <span><%= formatter.format(balance) %></span>
    </div>

    <div class="btn-container">
        <a href="Dashboard.jsp" class="btn">Back to Dashboard</a>
        <a href="Logout.jsp" class="btn">Logout</a>
    </div>
</div>

<div class="footer">
    &copy; 2025 Plutus Bank. All rights reserved.
</div>

</body>
</html>
