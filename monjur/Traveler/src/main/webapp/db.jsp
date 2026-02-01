<%@ page import="java.sql.*" %>
<%
    Connection con = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        // database name: travel_management
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/travel_db", "root","");
        pageContext.setAttribute("con", con);
    } catch (Exception e) {
        out.println("Connection Error: " + e.getMessage());
    }
%>