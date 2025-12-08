<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    Integer accountNoObj = (Integer) session.getAttribute("account_no");
    if (accountNoObj == null) {
        response.sendRedirect("Sign-in.jsp?error=sessionExpired");
        return;
    }

    int accountNo = accountNoObj;
    String fullName = "";

    // DB credentials
    String DB_URL = "jdbc:mysql://localhost:3306/Banking";
    String DB_USER = "root";
    String DB_PASSWORD = "Jan2006";

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    // Loan details
    String loanType = "N/A";
    Double loanAmount = 0.0;
    Double interestRate = 0.0;
    Integer tenure = 0;
    String status = "N/A";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

        // Get user full name
        String sqlName = "SELECT name FROM account WHERE account_no = ?";
        stmt = conn.prepareStatement(sqlName);
        stmt.setInt(1, accountNo);
        rs = stmt.executeQuery();
        if (rs.next()) {
            fullName = rs.getString("name");
        }
        rs.close();
        stmt.close();

        // Get loan details
        String sqlLoan = "SELECT loan_type, amount, interest_rate, tenure, status FROM loans WHERE account_no = ? AND status = 'Accepted'";
        stmt = conn.prepareStatement(sqlLoan);
        stmt.setInt(1, accountNo);
        rs = stmt.executeQuery();
        if (rs.next()) {
            loanType = rs.getString("loan_type");
            loanAmount = rs.getDouble("amount");
            interestRate = rs.getDouble("interest_rate");
            tenure = rs.getInt("tenure");
            status = rs.getString("status");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Apply for Loan - Plutus Bank</title>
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
            width: 500px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.6);
        }
        h2, h3 {
            text-align: center;
            color: #05acf4;
            font-family: Playfair Display, serif;
            font-size: 24px;
        }
        .user-details {
            text-align: center;
            margin-bottom: 20px;
            font-size: 18px;
            color: #333;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            font-weight: bold;
            color: #333;
        }
        input[type="number"],
        select,
        input[type="text"] {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 8px;
            box-sizing: border-box;
        }
        button {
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
        button:hover {
            background-color: #05acf4;
        }
        .loan-info {
            margin-top: 30px;
            padding: 15px;
            background-color: #f9f9f9;
            border: 1px solid #ccc;
            border-radius: 8px;
        }
        .message, .error {
            text-align: center;
            margin-bottom: 20px;
            font-size: 16px;
        }
        .message {
            color: green;
        }
        .error {
            color: red;
        }
        a.btn {
            display: block;
            width: 100%;
            background-color: coral;
            color: white;
            text-align: center;
            padding: 12px;
            border-radius: 8px;
            text-decoration: none;
            margin-top: 20px;
        }
        a.btn:hover {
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
    <h1>Plutus Bank Loan Application</h1>
</div>

<div class="container">
    <div class="user-details">
        <p><strong>Welcome,</strong> <%= fullName %></p>
        <p><strong>Account Number:</strong> <%= accountNo %></p>
    </div>

    <h2>Apply for Loan</h2>

    <% String errorMsg = request.getParameter("error"); %>
    <% if ("activeLoanExists".equals(errorMsg)) { %>
        <p class="error">❌ You already have an active loan. Please clear it before applying for a new one.</p>
    <% } %>
    <% String successMsg = request.getParameter("msg"); %>
<% if (successMsg != null) { %>
    <p class="message">✅ <%= successMsg %></p>
<% } %>

    <% if ("Accepted".equals(status)) { %>
        <div class="loan-info">
            <h3>Active Loan Details</h3>
            <p><strong>Type:</strong> <%= loanType %></p>
            <p><strong>Amount:</strong> ₹<%= loanAmount %></p>
            <p><strong>Interest Rate:</strong> <%= interestRate %> %</p>
            <p><strong>Tenure:</strong> <%= tenure %> years</p>
            <p><strong>Status:</strong> <%= status %></p>
        </div>
    <% } else { %>
        <form action="LoanServlet" method="post" onsubmit="return validateForm() && setInterestRate();">
            <div class="form-group">
                <label for="loanType">Loan Type:</label>
                <select id="loanType" name="loan_type" onchange="updateInterestRate()" required>
                    <option value="Home Loan">Home Loan</option>
                    <option value="Car Loan">Car Loan</option>
                    <option value="Education Loan">Education Loan</option>
                    <option value="Personal Loan">Personal Loan</option>
                </select>
            </div>

            <div class="form-group">
                <label for="loanAmount">Loan Amount:</label>
                <input type="number" id="loanAmount" name="loan_amt" min="5000" step="1000" required>
            </div>

            <div class="form-group">
                <label for="interestRate">Interest Rate (%):</label>
                <input type="text" id="interestRate" name="interest_rate" readonly>
            </div>

            <div class="form-group">
                <label for="tenure">Tenure (in years):</label>
                <input type="number" id="tenure" name="tenure" min="1" max="30" required>
            </div>

            <button type="submit">Apply for Loan</button>
        </form>
    <% } %>

    <a class="btn" href="Dashboard.jsp">Back to Dashboard</a>
</div>

<footer>
    <p>&copy; 2025 Plutus Bank. All Rights Reserved.</p>
</footer>

<script>
    const interestRates = {
        "Home Loan": 6.5,
        "Car Loan": 7.0,
        "Education Loan": 5.0,
        "Personal Loan": 10.0
    };

    function updateInterestRate() {
        const loanType = document.getElementById("loanType").value;
        document.getElementById("interestRate").value = interestRates[loanType];
    }

    function setInterestRate() {
        updateInterestRate();
        return true;
    }

    window.onload = updateInterestRate;

    function validateForm() {
        const loanAmount = document.getElementById("loanAmount").value;
        const tenure = document.getElementById("tenure").value;

        if (loanAmount < 5000 || loanAmount % 1000 !== 0) {
            alert("Loan amount must be at least ₹5000 and in multiples of 1000.");
            return false;
        }

        if (tenure < 1 || tenure > 30) {
            alert("Tenure must be between 1 and 30 years.");
            return false;
        }

        return true;
    }
</script>

</body>
</html>
