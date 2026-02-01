<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Travel Management System | Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            /* ✅ Vibrant gradient background */
            background: linear-gradient(135deg, #ff9a9e, #fad0c4, #fad0c4, #fbc2eb, #a6c1ee);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
        }

        @keyframes gradientBG {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        h1 {
            text-align: center;
            color: #fff;
            font-size: 2.5rem;
            margin-top: 40px;
            text-shadow: 2px 2px 6px rgba(0,0,0,0.3);
        }

        .menu {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin: 40px 0;
        }

        .btn {
            background: linear-gradient(135deg, #ff6a00, #ee0979);
            color: white;
            padding: 15px 35px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            font-size: 18px;
            font-weight: 600;
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }

        .section {
            max-width: 500px;
            background: rgba(255,255,255,0.9); /* ✅ Semi-transparent panel */
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            margin: 20px auto;
            display: none;
        }

        h2 {
            color: #ee0979;
            text-align: center;
            margin-bottom: 20px;
        }

        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: 500; color: #333; }
        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 10px;
            font-size: 14px;
        }

        .submit-btn {
            background: linear-gradient(135deg, #00c6ff, #0072ff);
            color: white;
            padding: 12px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            width: 100%;
            font-weight: 600;
            font-size: 16px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
            transition: transform 0.2s;
        }
        .submit-btn:hover {
            transform: translateY(-2px);
        }

        a {
            color: #0072ff;
            font-weight: 600;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<h1>🌍 Travel Management System</h1>

<!-- Menu Buttons -->
<div class="menu">
    <!-- ✅ Traveler button redirects to booking page -->
    <form action="customerBooking.jsp" method="get" style="display:inline;">
        <button class="btn">Traveler</button>
    </form>

    <!-- ✅ Admin button toggles login section -->
    <button class="btn" onclick="document.getElementById('adminSection').style.display='block'">Admin</button>
</div>

<!-- Admin Section -->
<div id="adminSection" class="section">
    <h2>Admin Login</h2>
    <form method="post" action="login.jsp">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>
        <button type="submit" class="submit-btn">Login</button>
    </form>
    <p style="text-align:center; margin-top:10px;">
        Not registered? <a href="adminRegister.jsp">Register here</a>
    </p>
</div>

</body>
</html>