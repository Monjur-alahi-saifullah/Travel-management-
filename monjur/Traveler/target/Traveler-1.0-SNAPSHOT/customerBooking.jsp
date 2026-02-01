<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Traveler Booking</title>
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
<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        Connection dbCon = (Connection) pageContext.getAttribute("con");
        String cname = request.getParameter("customer_name");
        String cphone = request.getParameter("customer_phone");
        String tripId = request.getParameter("trip_id");

        if (dbCon != null) {
            try {
                PreparedStatement ps = dbCon.prepareStatement(
                    "INSERT INTO booking (trip_id, customer_name, customer_phone) VALUES (?, ?, ?)"
                );
                ps.setInt(1, Integer.parseInt(tripId));
                ps.setString(2, cname);
                ps.setString(3, cphone);
                ps.executeUpdate();

                // ✅ Popup + Redirect to home page
                out.println("<script>alert('Booking Successful!'); window.location='index.jsp';</script>");
            } catch (Exception e) {
                out.println("<script>alert('Error: " + e.getMessage() + "'); window.location='index.jsp';</script>");
            }
        }
    }
%>

<h2>Traveler Booking</h2>
<form method="post">
    Name: <input type="text" name="customer_name" required><br><br>
    Phone: <input type="text" name="customer_phone" required><br><br>

    <!-- ✅ Dropdown for Trips -->
    <label>Select Trip</label>
    <select name="trip_id" required>
        <%
            Connection dbCon = (Connection) pageContext.getAttribute("con");
            if (dbCon != null) {
                try {
                    Statement st = dbCon.createStatement();
                    ResultSet rs = st.executeQuery("SELECT trip_id, trip_name, destination, date FROM trip");
                    while (rs.next()) {
        %>
                        <option value="<%= rs.getInt("trip_id") %>">
                            <%= rs.getString("trip_name") %> - <%= rs.getString("destination") %> ( <%= rs.getString("date") %> )
                        </option>
        <%
                    }
                } catch (Exception e) {
                    out.println("<option disabled>Error loading trips</option>");
                }
            }
        %>
    </select><br><br>

    <input type="submit" value="Book Trip">
</form>

</body>
</html>