<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Travel Management System</title>
</head>
<body>
<h2>Travel Management System</h2>

<%
    // JDBC connection setup
    String url = "jdbc:mysql://localhost:3306/travel_db";
    String user = "root";
    String password = "";
    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
    } catch (Exception e) {
        out.println("Database connection failed: " + e.getMessage());
    }

    // Handle admin actions
    String action = request.getParameter("action");
    if ("addTrip".equals(action)) {
        String tripName = request.getParameter("trip_name");
        String destination = request.getParameter("destination");
        String price = request.getParameter("price");
        String date = request.getParameter("date");
        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO trip (trip_name, destination, price, date) VALUES (?, ?, ?, ?)");
        ps.setString(1, tripName);
        ps.setString(2, destination);
        ps.setDouble(3, Double.parseDouble(price));
        ps.setString(4, date);
        ps.executeUpdate();
        out.println("<p>Trip added successfully!</p>");
    } else if ("deleteTrip".equals(action)) {
        int tripId = Integer.parseInt(request.getParameter("trip_id"));
        PreparedStatement ps = conn.prepareStatement("DELETE FROM trip WHERE trip_id=?");
        ps.setInt(1, tripId);
        ps.executeUpdate();
        out.println("<p>Trip deleted successfully!</p>");
    } else if ("bookTrip".equals(action)) {
        int tripId = Integer.parseInt(request.getParameter("trip_id"));
        String cname = request.getParameter("customer_name");
        String cphone = request.getParameter("customer_phone");
        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO booking (trip_id, customer_name, customer_phone) VALUES (?, ?, ?)");
        ps.setInt(1, tripId);
        ps.setString(2, cname);
        ps.setString(3, cphone);
        ps.executeUpdate();
        out.println("<p>Booking successful!</p>");
    }
%>

<!-- Admin Section -->
<h3>Admin Panel</h3>
<form method="post">
    <input type="hidden" name="action" value="addTrip">
    Trip Name: <input type="text" name="trip_name"><br>
    Destination: <input type="text" name="destination"><br>
    Price: <input type="text" name="price"><br>
    Date (YYYY-MM-DD): <input type="text" name="date"><br>
    <input type="submit" value="Add Trip">
</form>

<form method="post">
    <input type="hidden" name="action" value="deleteTrip">
    Trip ID: <input type="text" name="trip_id"><br>
    <input type="submit" value="Delete Trip">
</form>

<!-- Customer Section -->
<h3>Customer Booking</h3>
<form method="post">
    <input type="hidden" name="action" value="bookTrip">
    Trip ID: <input type="text" name="trip_id"><br>
    Name: <input type="text" name="customer_name"><br>
    Phone: <input type="text" name="customer_phone"><br>
    <input type="submit" value="Book Trip">
</form>

<!-- Show Trips -->
<h3>Available Trips</h3>
<%
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM trip");
    while (rs.next()) {
        out.println("<p>ID: " + rs.getInt("trip_id") +
                    ", Name: " + rs.getString("trip_name") +
                    ", Destination: " + rs.getString("destination") +
                    ", Price: " + rs.getDouble("price") +
                    ", Date: " + rs.getDate("date") + "</p>");
    }
%>

<!-- Show Bookings -->
<h3>Bookings</h3>
<%
    rs = st.executeQuery("SELECT b.booking_id, t.trip_name, b.customer_name, b.customer_phone " +
                         "FROM booking b JOIN trip t ON b.trip_id = t.trip_id");
    while (rs.next()) {
        out.println("<p>Booking ID: " + rs.getInt("booking_id") +
                    ", Trip: " + rs.getString("trip_name") +
                    ", Customer: " + rs.getString("customer_name") +
                    ", Phone: " + rs.getString("customer_phone") + "</p>");
    }
    conn.close();
%>

</body>
</html>