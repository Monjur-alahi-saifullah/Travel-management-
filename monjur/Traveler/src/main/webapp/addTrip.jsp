<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Trip | Travel System</title>
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f0f4f8; padding: 40px; }
        .container { max-width: 500px; background: white; padding: 30px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin: auto; }
        h2 { color: #0054A6; text-align: center; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-size: 14px; margin-bottom: 5px; }
        input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 10px; box-sizing: border-box; }
        .btn { width: 100%; padding: 12px; background: #28a745; color: white; border: none; border-radius: 10px; font-weight: 600; cursor: pointer; }
        .msg { padding: 10px; border-radius: 5px; margin-bottom: 20px; text-align: center; }
    </style>
</head>
<body>

<div class="container">
    <h2>? Add New Trip</h2>

    <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            Connection dbCon = (Connection) pageContext.getAttribute("con");
            String tripName = request.getParameter("tripName");
            String destination = request.getParameter("destination");
            String price = request.getParameter("price");
            String date = request.getParameter("date");

            if (dbCon != null) {
                try {
                    PreparedStatement psTrip = dbCon.prepareStatement(
                        "INSERT INTO trip (trip_name, destination, price, date) VALUES (?, ?, ?, ?)"
                    );
                    psTrip.setString(1, tripName);
                    psTrip.setString(2, destination);
                    psTrip.setDouble(3, Double.parseDouble(price));
                    psTrip.setString(4, date);
                    psTrip.executeUpdate();

                    out.println("<div class='msg' style='background:#dcfce7; color:#166534;'>? Trip Added Successfully!</div>");
                } catch (Exception e) {
                    out.println("<div class='msg' style='background:#fee2e2; color:#991b1b;'>Error: " + e.getMessage() + "</div>");
                }
            }
        }
    %>

    <form method="post">
        <div class="form-group">
            <label>Trip Name</label>
            <input type="text" name="tripName" required placeholder="Enter Trip Name">
        </div>
        <div class="form-group">
            <label>Destination</label>
            <input type="text" name="destination" required placeholder="Enter Destination">
        </div>
        <div class="form-group">
            <label>Price ($)</label>
            <input type="number" name="price" step="0.01" required>
        </div>
        <div class="form-group">
            <label>Date (YYYY-MM-DD)</label>
            <input type="text" name="date" required placeholder="2026-01-15">
        </div>
        <button type="submit" class="btn">Add Trip</button>
    </form>
</div>

</body>
</html>