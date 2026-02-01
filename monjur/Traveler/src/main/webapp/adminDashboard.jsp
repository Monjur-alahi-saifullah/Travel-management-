<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | Travel System</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f0f4f8; margin: 0; padding: 40px; }
        h1 { text-align: center; color: #0054A6; }
        .section { max-width: 800px; background: white; padding: 25px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin: 30px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { padding: 10px; border-bottom: 1px solid #eee; text-align: left; }
        th { background: #f1f5f9; color: #0054A6; }
        .btn { background: #3972f7; color: white; padding: 10px; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; }
        .msg { padding: 10px; border-radius: 5px; margin-bottom: 20px; text-align: center; }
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

<h1>🌍 Travel Management System - Admin Dashboard</h1>

<!-- ✅ Section 1: Show Trips Booked by Travelers -->
<div class="section">
    <h2>Traveler Bookings</h2>
    <table>
        <thead>
            <tr>
                <th>Booking ID</th>
                <th>Traveler Name</th>
                <th>Phone</th>
                <th>Trip Name</th>
                <th>Destination</th>
                <th>Date</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection dbCon = (Connection) pageContext.getAttribute("con");
                if (dbCon != null) {
                    try {
                        String sql = "SELECT b.booking_id, b.customer_name, b.customer_phone, " +
                                     "t.trip_name, t.destination, t.date " +
                                     "FROM booking b JOIN trip t ON b.trip_id = t.trip_id " +
                                     "ORDER BY b.booking_id DESC";
                        Statement stmt = dbCon.createStatement();
                        ResultSet rs = stmt.executeQuery(sql);

                        while (rs.next()) {
            %>
            <tr>
                <td>#<%= rs.getInt("booking_id") %></td>
                <td><%= rs.getString("customer_name") %></td>
                <td><%= rs.getString("customer_phone") %></td>
                <td><%= rs.getString("trip_name") %></td>
                <td><%= rs.getString("destination") %></td>
                <td><%= rs.getString("date") %></td>
            </tr>
            <%
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
                    }
                }
            %>
        </tbody>
    </table>
</div>

<!-- ✅ Section 2: Manipulate Trip Table -->
<div class="section">
    <h2>Manage Trips</h2>
    <%
        if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("action") != null) {
            try {
                String action = request.getParameter("action");
                if ("add".equals(action)) {
                    PreparedStatement ps = dbCon.prepareStatement(
                        "INSERT INTO trip (trip_name, destination, price, date) VALUES (?, ?, ?, ?)"
                    );
                    ps.setString(1, request.getParameter("tripName"));
                    ps.setString(2, request.getParameter("destination"));
                    ps.setDouble(3, Double.parseDouble(request.getParameter("price")));
                    ps.setString(4, request.getParameter("date"));
                    ps.executeUpdate();
                    out.println("<div class='msg' style='background:#dcfce7; color:#166534;'>✅ Trip Added!</div>");
                } else if ("delete".equals(action)) {
                    PreparedStatement ps = dbCon.prepareStatement("DELETE FROM trip WHERE trip_id=?");
                    ps.setInt(1, Integer.parseInt(request.getParameter("tripId")));
                    ps.executeUpdate();
                    out.println("<div class='msg' style='background:#fee2e2; color:#991b1b;'>❌ Trip Deleted!</div>");
                } else if ("update".equals(action)) {
                    PreparedStatement ps = dbCon.prepareStatement(
                        "UPDATE trip SET trip_name=?, destination=?, price=?, date=? WHERE trip_id=?"
                    );
                    ps.setString(1, request.getParameter("tripName"));
                    ps.setString(2, request.getParameter("destination"));
                    ps.setDouble(3, Double.parseDouble(request.getParameter("price")));
                    ps.setString(4, request.getParameter("date"));
                    ps.setInt(5, Integer.parseInt(request.getParameter("tripId")));
                    ps.executeUpdate();
                    out.println("<div class='msg' style='background:#dcfce7; color:#166534;'>✏️ Trip Updated!</div>");
                }
            } catch (Exception e) {
                out.println("<div class='msg' style='background:#fee2e2; color:#991b1b;'>Error: " + e.getMessage() + "</div>");
            }
        }
    %>

    <!-- Add Trip Form -->
   <form method="post">
    <input type="hidden" name="action" value="add">
    Trip Name: <input type="text" name="tripName" required><br>
    Destination: <input type="text" name="destination" required><br>
    Price: <input type="number" name="price" step="0.01" required><br>
    <label>Date</label>
    <input type="date" name="date" required><br>
    <button type="submit" class="btn">Add Trip</button>
</form>
    <br>

    <!-- Delete Trip Form -->
    <form method="post">
        <input type="hidden" name="action" value="delete">
        Trip ID: <input type="number" name="tripId" required><br>
        <button type="submit" class="btn">Delete Trip</button>
    </form>
    <br>

    <!-- Update Trip Form -->
    <form method="post">
    <input type="hidden" name="action" value="update">
    Trip ID: <input type="number" name="tripId" required><br>
    Trip Name: <input type="text" name="tripName" required><br>
    Destination: <input type="text" name="destination" required><br>
    Price: <input type="number" name="price" step="0.01" required><br>
    <label>Date</label>
    <input type="date" name="date" required><br>
    <button type="submit" class="btn">Update Trip</button>
</form>
</div>

</body>
</html>