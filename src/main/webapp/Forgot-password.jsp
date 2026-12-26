<%-- 
    Document   : Forgot-password
    Created on : 19 Feb 2025
    Author     : Dell
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plutus Bank - Forgot Password</title>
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

        .forgot-container {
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
            font-family: playfair display;
            font-size: 24px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
            color: #333;
        }

        input[type="text"],
        input[type="email"],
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

        .back-to-login {
            text-align: right;
            margin-top: 10px;
        }

        .back-to-login a {
            color: coral;
            text-decoration: none;
        }

        .back-to-login a:hover {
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

    <script>
        // JavaScript for validating email and account number
        function validateForm() {
            var email = document.getElementById("email").value;
            var accNo = document.getElementById("accNo").value;
            var errorMessage = "";

            // Email validation
            var emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-z]{2,4}$/;
            if (!emailPattern.test(email)) {
                errorMessage += "⚠️ Please enter a valid email address!\\n";
            }

            // Account number validation (6 digits)
            var accNoPattern = /^[0-9]{6}$/;
            if (!accNoPattern.test(accNo)) {
                errorMessage += "⚠️ Account number must be exactly 6 digits!\\n";
            }

            // Show error if any
            if (errorMessage !== "") {
                alert(errorMessage);
                return false;
            }

            return true;
        }
    </script>
</head>

<body>

    <div class="header-container">
        <h1>Plutus Bank</h1>
    </div>

    <div class="forgot-container">
        <h2>Forgot Password</h2>

        <form action="ForgotPasswordServlet" method="post" onsubmit="return validateForm();">
            <div class="form-group">
                <label for="email">Enter your registered Email</label>
                <input type="email" id="email" name="email" placeholder="Enter your Email" required>
            </div>
            <div class="form-group">
                <label for="account_no">Enter your Account Number (6 digits)</label>
                <input type="number" id="account_no" name="account_no" placeholder="Enter your 6-digit Account Number" required>
            </div>
            <input type="submit" value="Reset Password">
        </form>

        <div class="back-to-login">
            <a href="Sign-in.jsp">Back to Login</a>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
    </footer>

</body>

</html>
