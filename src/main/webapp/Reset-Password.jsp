<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("Forgot-password.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Reset Password - Plutus Bank</title>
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

        .reset-container {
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
        // Validate new password and confirm password
        		function validatePasswords() {
        		    var newPassword = document.getElementById("newPassword").value;
        		    var confirmPassword = document.getElementById("confirmPassword").value;

        		    // Minimum 6 characters validation
        		    if (newPassword.length < 6) {
        		        alert("⚠️ Password must be at least 6 characters long.");
        		        return false;
        		    }
        		    if (newPassword !== confirmPassword) {
        		        alert("⚠️ New password and confirm password do not match!");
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

    <div class="reset-container">
        <h2>Reset Your Password</h2>

       
        

        <form action="ResetPasswordServlet" method="post" onsubmit="return validatePasswords();">
            <input type="hidden" name="email" value="<%= email %>">
            <div class="form-group">
                <label for="newPassword">Enter New Password</label>
                <input type="password" id="newPassword" name="newPassword" placeholder="Enter New Password" required>
            </div>
            <div class="form-group">
                <label for="confirmPassword">Confirm New Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm New Password"
                    required>
            </div>
            <input type="submit" value="Update Password">
        </form>
    </div>

    <footer>
        <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
    </footer>

</body>

</html>
