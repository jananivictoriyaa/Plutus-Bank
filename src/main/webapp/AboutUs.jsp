<%-- 
    Document   : AboutUs
    Created on : 19 Feb 2025, 7:22:45 am
    Author     : Dell
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Plutus Bank</title>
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
            color: black; /* Removed the blue color */
            text-align: left;
            font-family: Playfair Display, serif;
        }

        p {
            font-size: 16px;
            line-height: 1.6;
            text-align: justify;
        }

        /* Removed blue background and borders from containers */
        .services, .leadership, .security, .testimonials {
            margin-top: 30px;
            padding: 20px;
            border-radius: 5px;
            background-color: #fff;
            border-left: 5px solid transparent; /* No colored border */
        }

        .team {
            display: flex;
            justify-content: space-around;
            margin-top: 20px;
        }

        .member {
            text-align: center;
            padding: 15px;
        }

        .member img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            box-shadow: 0px 0px 5px gray;
        }

        blockquote {
            font-style: italic;
            padding: 15px;
            margin: 20px 0;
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
        <h1>About Plutus Bank</h1>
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
        <h1>Welcome to Plutus Bank</h1>
        <p>Plutus Bank is one of the leading financial institutions, committed to providing secure and innovative banking services. With a history of excellence spanning over two decades, we aim to serve our customers with the best financial solutions.</p>

        <h2>Our History</h2>
        <p>Founded in the year 2000, Plutus Bank started as a small community bank. Over the years, we expanded to become a global financial institution with branches in over 50 countries. Our dedication to customer satisfaction and technological advancements has made us a trusted name in banking.</p>

        <div class="services">
            <h2>Our Services</h2>
            <p>At Plutus Bank, we offer a wide range of financial products and services:</p>
            <ul>
                <li>Personal and Business Banking</li>
                <li>Online and Mobile Banking</li>
                <li>Investment and Wealth Management</li>
                <li>Loans and Mortgages</li>
                <li>Credit and Debit Card Services</li>
                <li>Insurance and Retirement Plans</li>
            </ul>
        </div>

        

        <div class="security">
            <h2>Our Security Measures</h2>
            <p>Ensuring the security of our customers' financial information is our top priority. We employ the latest cybersecurity technologies, including:</p>
            <ul>
                <li>Advanced encryption for online transactions</li>
                <li>Multi-factor authentication for secure access</li>
                <li>24/7 fraud monitoring and prevention</li>
                <li>Regular security audits and updates</li>
            </ul>
        </div>

        <div class="testimonials">
            <h2>What Our Customers Say</h2>
            <blockquote>
                "Plutus Bank has made banking easier for me. Their online services are secure and user-friendly." - <strong>Emily R.</strong>
            </blockquote>
            <blockquote>
                "I appreciate the excellent customer service and fast loan processing!" - <strong>David L.</strong>
            </blockquote>
        </div>

        <h2>Contact Us</h2>
        <p>If you have any questions or need assistance, feel free to reach out to us.</p>
        <p><strong>Email:</strong> support@Plutusbank.com</p>
        <p><strong>Phone:</strong> +1 234 567 890</p>
        <p><strong>Address:</strong> 123 Finance Street, City, Country</p>

    </div>

    <footer>
        <p>&copy; 2025 Plutus Bank. All rights reserved.</p>
    </footer>

</body>
</html>
