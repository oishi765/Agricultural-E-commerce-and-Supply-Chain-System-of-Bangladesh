<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.SQLException" %>

<%
    Connection conn = null;
    String dbName = "oishi8622";
    String dbUser = "root";
    String dbPass = "oishi123";
    String url = "jdbc:mysql://localhost:3306/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String driver = "com.mysql.cj.jdbc.Driver";

    try {
        Class.forName(driver);
        conn = DriverManager.getConnection(url, dbUser, dbPass);
        // IMPORTANT: name must match what login.jsp reads
        request.setAttribute("conn", conn);
        // do NOT print success message to page in production
        // out.println("? Database connected successfully!");
    } catch (Exception e) {
        out.println("? Database connection failed: " + e.getMessage());
        e.printStackTrace(); // server log
    }
%>
