<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String orderIdStr = request.getParameter("orderId");
    String newStatus = request.getParameter("status");

    if (orderIdStr != null && newStatus != null) {
        try {
            int orderId = Integer.parseInt(orderIdStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); // *** পাসওয়ার্ড দিন ***
            
            String sql = "UPDATE orders SET status = ? WHERE id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newStatus);
            pstmt.setInt(1, orderId);
            pstmt.executeUpdate();

            pstmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    // কাজ শেষে Manage Orders পেজে ফেরত পাঠানো হচ্ছে
    response.sendRedirect("admin_dashboard.jsp?page=orders");
%>