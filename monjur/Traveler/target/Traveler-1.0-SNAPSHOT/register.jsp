<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Traveler Registration | Travel System</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f0f7ff; display: flex; flex-direction: column; align-items: center; min-height: 100vh; margin: 0; padding-top: 100px; }
        .container { background: white; padding: 40px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); width: 400px; text-align: center; }
        h2 { color: #0054A6; margin-bottom: 25px; }
        input { width: 100%; padding: 12px; margin-bottom: 15px; border: 1.5px solid #e2e8f0; border-radius: 10px; box-sizing: border-box; font-family: inherit; }
        .btn-reg { width: 100%; padding: 12px; background: #3972f7; color: white; border: none; border-radius: 10px; font-weight: 600; cursor: pointer; transition: 0.3s; }
        .btn-reg:hover { background: #2563eb; transform: translateY(-2px); }
        .msg { padding: 10px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; }
        .back-link { display: block; margin-top: 20px; color: #718096; text-decoration: none; font-size: 13px; }
    </style>
</head>
<body>

<div class="container">
    <h2>👤 Traveler Register</h2>

    <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            Connection dbCon = (Connection) pageContext.getAttribute("con");
            String id = request.getParameter("id");
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            String mail = request.getParameter("mail");

            if (dbCon != null) {
                try {
                    PreparedStatement ps = dbCon.prepareStatement(
                        "INSERT INTO traveler (traveler_id, name, phone, mail) VALUES (?, ?, ?, ?)"
                    );
                    ps.setInt(1, Integer.parseInt(id));
                    ps.setString(2, name);
                    ps.setString(3, phone);
                    ps.setString(4, mail);

                    if (ps.executeUpdate() > 0) {
                        out.println("<div class='msg' style='background:#dcfce7; color:#166534;'>✔ Registration Successful!</div>");
                    }
                } catch (Exception e) {
                    out.println("<div class='msg' style='background:#fee2e2; color:#991b1b;'>Error: ID already exists or Data Error.</div>");
                }
            }
        }
    %>

    <form method="post">
        <input type="number" name="id" placeholder="Assign an ID (e.g. 101)" required>
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="text" name="phone" placeholder="Phone Number" required>
        <input type="email" name="mail" placeholder="Email Address" required>
        <button type="submit" class="btn-reg">Register Traveler</button>
    </form>
    
    <a href="booking.jsp" class="back-link">Go to Booking Page →</a>
</div>

</body>
</html>