<%@ page import="java.sql.*" %>
<html>
<head><title>Admin Login</title></head>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 0;
        /* ? Vibrant animated gradient background */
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
        background: rgba(255,255,255,0.9); /* ? semi-transparent panel */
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
<body>
<h2>Admin Login</h2>
<form method="post" action="login.jsp">
    Username: <input type="text" name="username"><br>
    Password: <input type="password" name="password"><br>
    <input type="submit" value="Login">
</form>

<%
if(request.getParameter("username") != null){
    String uname = request.getParameter("username");
    String pass = request.getParameter("password");

    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/travel_db","root","");
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM admin WHERE username=? AND password=?");
    ps.setString(1, uname);
    ps.setString(2, pass);
    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        session.setAttribute("admin", uname);
        response.sendRedirect("adminDashboard.jsp");
    } else {
        out.println("<p style='color:red'>Invalid credentials</p>");
    }
    conn.close();
}
%>
</body>
</html>
