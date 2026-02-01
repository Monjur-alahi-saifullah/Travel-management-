<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Travel Management System - Home</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f9f9f9; text-align: center; }
        h1 { color: #2c3e50; }
        .menu { margin: 20px; }
        .menu a {
            display: inline-block;
            margin: 10px;
            padding: 12px 20px;
            background-color: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .menu a:hover { background-color: #2980b9; }
    </style>
</head>
<body>
    <h1>Welcome to Travel Management System</h1>
    <p>Please choose your role:</p>

    <div class="menu">
        <!-- Admin Section -->
        <a href="login.jsp">Admin Login</a>
        <a href="adminRegister.jsp">Admin Register</a>
    </div>

    <div class="menu">
        <!-- Customer Section -->
        <a href="customerBooking.jsp">Customer Booking</a>
    </div>
</body>
</html>