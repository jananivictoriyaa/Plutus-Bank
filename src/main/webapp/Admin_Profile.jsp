<%-- 
    Document   : Admin_Profile
    Created on : 20 Mar 2025, 10:00:37 am
    Author     : Dell
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Profile - Plutus Bank</title>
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
        .container {
            width: 50%;
            margin: auto;
            background: white;
            padding: 20px;
            box-shadow: 0px 0px 10px gray;
            margin-top: 50px;
            border-radius: 10px;
        }
        h1 {
            color:coral;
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
            cursor: pointer;
            text-decoration: none;
            margin-top: 10px;
            display: inline-block;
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
        .edit-btn {
            background-color: #28a745;
        }
        .edit-btn:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

    <div class="header">
        <strong>Plutus Bank - Admin Profile</strong>
    </div>

    <div class="container">
        <h1>Admin Profile</h1>

        <div class="profile-info">
            <label>Admin ID:</label>
            <span>101</span>

            <label>Full Name:</label>
            <span>Victoria</span>

            <label>Email:</label>
            <span>plutusbank@gmail.com</span>

            <label>Role:</label>
            <span>Admin</span>

            <label>Contact Number:</label>
            <span>1237865001</span>
        </div>

        <div class="btn-container">
            <a href="Admin_Dashboard.jsp" class="btn">Back to Dashboard</a>
        </div>
    </div>

    <div class="footer">
        &copy; 2025 Plutus Bank. All rights reserved.
    </div>

</body>
</html>
