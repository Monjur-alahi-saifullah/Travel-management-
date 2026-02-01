<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Registration</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f0f4f8; padding: 40px; }
        .container { max-width: 500px; background: white; padding: 30px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin: auto; }
        h2 { color: #0054A6; text-align: center; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-size: 14px; margin-bottom: 5px; }
        input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 10px; box-sizing: border-box; }
        .btn { width: 100%; padding: 12px; background: #3972f7; color: white; border: none; border-radius: 10px; font-weight: 600; cursor: pointer; }
        .msg { padding: 10px; border-radius: 5px; margin-bottom: 20px; text-align: center; }
        .login-link { text-align: center; margin-top: 15px; }
    </style>
    <style>
    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 0;
        /* ✅ Vibrant animated gradient background */
        background: linear-gradient(135deg, #ff9a9e, #fad0c4, #fbc2eb, #a6c1ee);
        background-size: 400% 400%;
        animation: gradientBG 15s ease infinite;
    }
    @keyframes gradientBG {
        0% {background-position: 0% 50%;}
        50% {background-position: 100% 50%;}
        100% {background-position: 0% 50%;}
    }

    h1, h2 {
        text-align: center;
        color: #fff;
        text-shadow: 2px 2px 6px rgba(0,0,0,0.3);
    }

    .container, .section {
        max-width: 600px;
        background: rgba(255,255,255,0.9); /* ✅ semi-transparent panel */
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        margin: 40px auto;
    }

    .form-group { margin-bottom: 15px; }
    label { display: block; margin-bottom: 5px; font-weight: 500; color: #333; }
    input, select {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 10px;
        font-size: 14px;
    }

    .btn, .submit-btn {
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
    .btn:hover, .submit-btn:hover {
        transform: translateY(-2px);
    }

    a {
        color: #ee0979;
        font-weight: 600;
        text-decoration: none;
    }
    a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div class="container">
    <h2>👨‍💼 Admin Registration</h2>

    <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            Connection dbCon = (Connection) pageContext.getAttribute("con");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");

            if (dbCon != null) {
                try {
                    PreparedStatement ps = dbCon.prepareStatement(
                        "INSERT INTO admin (username, password, email) VALUES (?, ?, ?)"
                    );
                    ps.setString(1, username);
                    ps.setString(2, password);
                    ps.setString(3, email);
                    ps.executeUpdate();

                    out.println("<div class='msg' style='background:#dcfce7; color:#166534;'>✅ Admin Registered Successfully!</div>");
//                    out.println("<div class='login-link'><a href='login.jsp'>👉 Click here to Login</a></div>");
                } catch (Exception e) {
                    out.println("<div class='msg' style='background:#fee2e2; color:#991b1b;'>Error: " + e.getMessage() + "</div>");
                }
            }
        }
    %>

    <form method="post">
        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>
        
        <button type="submit" class="btn">Register</button>
    </form>

    <!-- ✅ Suggest login even before registering -->
    <div class="login-link">
        Already registered? 
        <a href="login.jsp">Login here</a>
    </div>
</div>

</body>
</html>