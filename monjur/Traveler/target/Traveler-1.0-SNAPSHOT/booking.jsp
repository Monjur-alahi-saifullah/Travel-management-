<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Trip Booking | Travel System</title>
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f0f4f8; padding: 40px; }
        .container { max-width: 500px; background: white; padding: 30px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin: auto; }
        h2 { color: #0054A6; text-align: center; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-size: 14px; margin-bottom: 5px; }
        input, select { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 10px; box-sizing: border-box; }
        .btn { width: 100%; padding: 12px; background: #3972f7; color: white; border: none; border-radius: 10px; font-weight: 600; cursor: pointer; }
        .msg { padding: 10px; border-radius: 5px; margin-bottom: 20px; text-align: center; }
    </style>
</head>
<body>

<div class="container">
    <h2>? Book Your Trip</h2>

    <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            Connection dbCon = (Connection) pageContext.getAttribute("con");
            String travelerId = request.getParameter("travelerId");
            String tripId = request.getParameter("tripId");
            String amount = request.getParameter("amount");
            String method = request.getParameter("method");

            if (dbCon != null) {
                try {
                    // ?. Booking insert kora
                    PreparedStatement psBook = dbCon.prepareStatement(
                        "INSERT INTO booking (traveler_id, trip_id, booking_date) VALUES (?, ?, CURDATE())",
                        Statement.RETURN_GENERATED_KEYS
                    );
                    psBook.setInt(1, Integer.parseInt(travelerId));
                    psBook.setInt(2, Integer.parseInt(tripId));
                    psBook.executeUpdate();

                    // Notun Booking ID neya payment table-er jonno
                    ResultSet rs = psBook.getGeneratedKeys();
                    if (rs.next()) {
                        int newBookingId = rs.getInt(1);

                        // ?. Payment insert kora (ER Diagram onujayi)
                        PreparedStatement psPay = dbCon.prepareStatement(
                            "INSERT INTO payment (booking_id, amount, method) VALUES (?, ?, ?)"
                        );
                        psPay.setInt(1, newBookingId);
                        psPay.setDouble(2, Double.parseDouble(amount));
                        psPay.setString(3, method);
                        psPay.executeUpdate();

                        out.println("<div class='msg' style='background:#dcfce7; color:#166534;'>? Booking & Payment Successful! ID: "+newBookingId+"</div>");
                    }
                } catch (Exception e) {
                    out.println("<div class='msg' style='background:#fee2e2; color:#991b1b;'>Error: " + e.getMessage() + "</div>");
                }
            }
        }
    %>

    <form method="post">
        <div class="form-group">
            <label>Traveler ID</label>
            <input type="number" name="travelerId" required placeholder="Enter Traveler ID">
        </div>
        <div class="form-group">
            <label>Trip ID</label>
            <input type="number" name="tripId" required placeholder="Enter Trip ID">
        </div>
        <div class="form-group">
            <label>Payment Amount ($)</label>
            <input type="number" name="amount" step="0.01" required>
        </div>
        <div class="form-group">
            <label>Payment Method</label>
            <select name="method">
                <option value="Credit Card">Credit Card</option>
                <option value="bKash/MFS">bKash / MFS</option>
                <option value="Cash">Cash</option>
            </select>
        </div>
        <button type="submit" class="btn">Confirm Booking</button>
    </form>
</div>

</body>
</html>