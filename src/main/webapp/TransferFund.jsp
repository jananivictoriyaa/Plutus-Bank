<%@ page import="java.sql.*,java.util.*" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("account_no") == null) {
        response.sendRedirect("Sign-in.jsp?error=sessionExpired");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
    int accountNo = (Integer) session.getAttribute("account_no");
    double balance = (Double) session.getAttribute("balance");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Plutus Bank - Fund Transfer</title>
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

        .container {
            width: 400px;
            margin: 60px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.6);
        }

        h2 {
            text-align: center;
            color: #05acf4;
            font-family: playfair display;
            font-size: 24px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 15px;
            color: #333;
        }

        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }

        input[type="submit"] {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            background-color: coral;
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #05acf4;
        }

        .info, .error {
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
            font-size: 16px;
        }

        .info {
            color: green;
        }

        .error {
            color: red;
        }

        .user-info {
            margin-bottom: 10px;
            font-size: 15px;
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
        .back-to-dashboard
        {
        	text-align: right;
        	 margin-top: 15px;
        }
    </style>

    <script>
        function validateTransfer() {
            var receiver = document.forms["transferForm"]["receiver_account"].value;
            var amount = document.forms["transferForm"]["amount"].value;

            if (receiver === "" || amount === "") {
                alert("All fields are required.");
                return false;
            }

            if (isNaN(receiver) || receiver.length !== 6) {
                alert("Receiver account number must be a 6-digit number.");
                return false;
            }

            if (isNaN(amount) || parseFloat(amount) <= 0) {
                alert("Please enter a valid transfer amount.");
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

    <div class="container">
        <h2>Fund Transfer</h2>

        <div class="user-info">
            <p><strong>Available Balance:</strong> &#8377; <%=balance%></p>
        </div>

        <form name="transferForm" action="FundTransferServlet" method="post" onsubmit="return validateTransfer()">
            <label for="receiver_account">Receiver's Account Number</label>
            <input type="text" name="receiver_account" maxlength="6" placeholder="Enter 6-digit account number" required>

            <label for="amount">Amount &#8377;</label>
            <input type="number" name="amount" step="0.01" placeholder="Enter amount to transfer" required>

            <input type="submit" value="Transfer">
            <div class="back-to-dashboard">
            <a href="Dashboard.jsp" style="color: coral; text-decoration: none; font-weight: bold;"> Back to Dashboard</a>
        </div>
            
        </form>

        <!-- ✅ Show success or error message -->
        <%
            String msg = (String) request.getAttribute("message");
            if (msg != null) {
                if (msg.contains("✅")) {
        %>
                    <div class="info"><%= msg %></div>
        <%
                } else {
        %>
                    <div class="error"><%= msg %></div>
        <%
                }
            }
        %>
    </div>

    <footer>
        <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
    </footer>

</body>
</html>
