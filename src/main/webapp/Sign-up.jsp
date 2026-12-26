<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - Plutus Bank</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }

        .container {
            width: 400px;
            margin: 50px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.6);
        }

        h2 {
            text-align: center;
            color: #05acf4;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
            color: #333;
        }

        input,
        select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: coral;
            color: white;
            padding: 12px;
            font-size: 16px;
            cursor: pointer;
            border: none;
            border-radius: 8px;
        }

        input[type="submit"]:hover {
            background-color: #05acf4;
        }

        .error {
            color: red;
            font-size: 14px;
        }
    </style>

     <script>
        function validateForm() {
            // Validate name (only alphabets)
            var name = document.getElementById("name").value.trim();
            var namePattern = /^[A-Za-z\s]+$/;
            if (name === "") {
                alert("Name is required.");
                return false;
            }
            if (!namePattern.test(name)) {
                alert("Name must contain only alphabets.");
                return false;
            }

            // Validate email
            var email = document.getElementById("email").value.trim();
            var emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
            if (email === "") {
                alert("Email is required.");
                return false;
            }
            if (!emailPattern.test(email)) {
                alert("Invalid email format. Please enter a valid email.");
                return false;
            }

            // Validate password length
            var password = document.getElementById("password").value;
            if (password === "") {
                alert("Password is required.");
                return false;
            }
            if (password.length !== 6) {
                alert("Password must be exactly 6 characters.");
                return false;
            }

            // Validate age
            var age = document.getElementById("age").value;
            if (age === "") {
                alert("Age is required.");
                return false;
            }
            if (age < 18 || age > 120) {
                alert("Age must be between 18 and 120.");
                return false;
            }

            // Validate minimal balance
            var minimalBalance = document.getElementById("minimalBalance").value;
            if (minimalBalance === "" || isNaN(minimalBalance) || parseFloat(minimalBalance) < 1000) {
                alert("Minimal balance must be at least 1000.");
                return false;
            }

            return true; // Submit the form if all validations pass
        }
    </script>
</head>

<body>

    <div class="container">
        <h2>Sign Up for Plutus Bank</h2>

        <!-- Error message display -->
        <%
            String error = request.getParameter("error");
            if ("emailExists".equals(error)) {
        %>
        <p class="error">Email already exists. Please use another email.</p>
        <% } else if ("registrationFailed".equals(error)) { %>
        <p class="error">Registration failed. Please try again.</p>
        <% } %>

        <!-- Registration form -->
        <form action="RegistrationServlet" method="POST" onsubmit="return validateForm();">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>

            <label for="email">Email:</label>
            <input type="text" id="email" name="email" required>

            <label for="password">Password (6 characters):</label>
            <input type="password" id="password" name="password" required>

            <label for="age">Age:</label>
            <input type="number" id="age" name="age" required min="18" max="120">

            <label for="gender">Gender:</label>
            <select id="gender" name="gender" required>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="others">Others</option>
            </select>

            <label for="minimalBalance">Minimal Balance (Min: 1000):</label>
            <input type="number" id="minimalBalance" name="minimalBalance" min="100" step="any" required>

            <input type="submit" value="Register">
        </form>
    </div>

</body>

</html>