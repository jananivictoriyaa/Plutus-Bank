<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plutus Bank - Login</title>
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

        .login-container {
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
        input[type="password"] {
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

        .forgot-password {
            text-align: right;
            margin-top: 10px;
        }

        .forgot-password a {
            color: coral;
            text-decoration: none;
        }

        .forgot-password a:hover {
            color: #05acf4;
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

        .error {
            color: red;
            text-align: center;
            margin-bottom: 15px;
        }
    </style>
    <script>
        function validateForm() {
            var email = document.forms["loginForm"]["email"].value;
            var password = document.forms["loginForm"]["password"].value;

            if (email === "" || password === "") {
                alert("Both fields are required.");
                return false;
            }

            // Email validation regex
            var emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
            if (!emailPattern.test(email)) {
                alert("Please enter a valid email address.");
                return false;
            }

            // Password must be exactly 6 characters
            if (password.length !== 6) {
                alert("Password must be exactly 6 characters.");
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

    <div class="login-container">
        <h2>Login to Your Account</h2>

        <% 
            String error = request.getParameter("error");
            if ("invalid".equals(error)) {
        %>
            <div class="error">Invalid email or password. Please try again.</div>
        <% 
            } else if ("sessionExpired".equals(error)) { 
        %>
            <div class="error">Your session has expired. Please log in again.</div>
        <% } %>

        <form name="loginForm" action="LoginServlet" method="POST" onsubmit="return validateForm()">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="text" id="email" name="email" placeholder="Enter your Email" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required>
            </div>
            <input type="submit" value="Login">
        </form>

        <div class="forgot-password">
            <a href="Sign-up.jsp">Create a new account?</a> |
            <a href="Forgot-password.jsp">Forgot Password?</a>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
    </footer>

</body>

</html>
