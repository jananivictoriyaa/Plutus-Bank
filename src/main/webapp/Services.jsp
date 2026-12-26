<%-- 
    Document   : Services
    Created on : 19 Feb 2025, 7:22:57 am
    Author     : Dell
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Our Services - Plutus Bank</title>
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

        .nav-bar {
            display: flex;
            justify-content: space-around;
            background-color: coral;
            padding: 15px 0;
            box-shadow: 0 0 10px rgba(255, 182, 193, 0.6);
        }

        .nav-bar a {
            color: white;
            text-decoration: none;
            font-size: 18px;
            padding: 10px 20px;
            border-radius: 8px;
        }

        .nav-bar a:hover {
            background-color: #05acf4;
        }

        .container {
            width: 80%;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(255, 182, 193, 0.6);
        }

        h1 {
            color: red;
            text-align: center;
            font-family: Playfair Display, serif;
        }

        h2 {
            color: black;
            text-align: left;
            font-family: Playfair Display, serif;
        }

        p {
            font-size: 16px;
            line-height: 1.6;
            text-align: justify;
        }

        .footer {
            text-align: center;
            margin-top: 30px;
            padding: 10px;
            background-color: coral;
            box-shadow: 0 0 10px rgba(255, 182, 193, 0.6);
        }

        .footer p {
            margin: 10px 0;
            color: white;
        }
    </style>
</head>
<body>

    <div class="header-container">
        <h1>Our Banking Services</h1>
    </div>

    <div class="nav-bar">
        <a href="Dashboard.jsp">Home</a>
        <a href="Deposit.jsp">Deposit</a>
        <a href="TransactionHistory.jsp">Transactions</a>
        <a href="TransferFund.jsp">Transfer Fund</a>
        <a href="MyProfile.jsp">My Profile</a>
        <a href="Services.jsp">Services</a>
        <a href="AboutUs.jsp">About Us</a>
        <a href="Logout.jsp">Logout</a>
    </div>

    <div class="container">
        <h1>Comprehensive Financial Services</h1>
        <p>Plutus Bank is dedicated to offering a wide range of financial services to meet the needs of individuals, businesses, and corporate clients.</p>

        <h2>Personal Banking</h2>
        <p>We offer tailored solutions for individuals, including:</p>
        <ul>
            <li>Checking and Savings Accounts</li>
            <li>Fixed Deposits and Recurring Deposits</li>
            <li>Credit and Debit Cards</li>
            <li>24/7 Online and Mobile Banking</li>
        </ul>

        <h2>Business Banking</h2>
        <p>Our business banking solutions include:</p>
        <ul>
            <li>Business Checking and Savings Accounts</li>
            <li>Business Loans and Credit Lines</li>
            <li>Merchant Services and Payment Solutions</li>
            <li>Payroll and Employee Benefits Management</li>
        </ul>

        <h2>Loans and Mortgages</h2>
        <p>We provide flexible loan options to help you achieve your financial goals:</p>
        <ul>
            <li>Personal Loans</li>
            <li>Home Loans and Mortgages</li>
            <li>Auto Loans</li>
            <li>Business and Commercial Loans</li>
        </ul>

        <h2>Investment and Wealth Management</h2>
        <p>Grow and secure your wealth with our expert services:</p>
        <ul>
            <li>Mutual Funds and Stock Investments</li>
            <li>Retirement and Pension Plans</li>
            <li>Financial Planning and Advisory</li>
            <li>Tax-Saving Investment Options</li>
        </ul>

        <h2>Insurance Services</h2>
        <p>Protect your future with our insurance solutions:</p>
        <ul>
            <li>Life Insurance Plans</li>
            <li>Health and Medical Insurance</li>
            <li>Home and Auto Insurance</li>
            <li>Travel and Business Insurance</li>
        </ul>

        <h2>Digital Banking</h2>
        <p>Access your finances anytime, anywhere:</p>
        <ul>
            <li>Secure Internet Banking</li>
            <li>Mobile Banking App</li>
            <li>Instant Fund Transfers (IMPS, NEFT, RTGS)</li>
            <li>UPI and QR Code Payments</li>
        </ul>

        <h2>Why Choose Plutus Bank?</h2>
        <p>We provide top-tier financial solutions with:</p>
        <ul>
            <li>Secure and Reliable Banking</li>
            <li>24/7 Customer Support</li>
            <li>Cutting-edge Technology and Digital Services</li>
            <li>Transparent and Competitive Interest Rates</li>
        </ul>

        <h2>Get in Touch</h2>
        <p>If you have any queries about our services, feel free to contact us:</p>
        <p><strong>Email:</strong> support@Plutusbank.com</p>
        <p><strong>Phone:</strong> +1 234 567 890</p>
        <p><strong>Address:</strong> 123 Finance Street, City, Country</p>
    </div>

    <div class="footer">
        <p>&copy; 2025 Plutus Bank. All rights reserved.</p>
    </div>

</body>
</html>
