<%-- 
    Document   : Logout
    Created on : 26 Feb 2025, 5:10:16 pm
    Author     : Dell
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout - Plutus Bank</title>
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

        .logout-container {
            width: 350px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.6);
            text-align: center;
        }

        h1 {
            color: #05acf4;
            font-family: Playfair Display, serif;
            font-size: 24px;
            margin-bottom: 15px;
        }

        p {
            color: #333;
            font-size: 16px;
            margin-bottom: 20px;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background-color: coral;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .btn:hover {
            background-color: #05acf4;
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
    
    <div class="logout-container">
        <h1>Logout successfully</h1>
        <p>You have been logged out successfully as an Admin.</p><p> Click below to return to login page.</p>
        <a href="Sign-in.jsp" class="btn">Login Again</a>
    </div>

    <footer>
        <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
    </footer>
</body>
</html>
