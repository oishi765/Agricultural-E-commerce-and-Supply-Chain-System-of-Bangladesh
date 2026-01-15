<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String orderIdStr = request.getParameter("id");
    if (orderIdStr != null) {
        try {
            int orderId = Integer.parseInt(orderIdStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); // *** পাসওয়ার্ড দিন ***

            // Foreign Key Constraint এরর এড়ানোর জন্য প্রথমে order_item থেকে ডিলিট করতে হবে
            String deleteItemsSql = "DELETE FROM order_item WHERE order_id = ?";
            PreparedStatement pstmt1 = conn.prepareStatement(deleteItemsSql);
            pstmt1.setInt(1, orderId);
            pstmt1.executeUpdate();
            pstmt1.close();

            // এরপর orders টেবিল থেকে ডিলিট করতে হবে
            String deleteOrderSql = "DELETE FROM orders WHERE id = ?";
            PreparedStatement pstmt2 = conn.prepareStatement(deleteOrderSql);
            pstmt2.setInt(1, orderId);
            pstmt2.executeUpdate();
            pstmt2.close();
            
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    // কাজ শেষে Manage Orders পেজে ফেরত পাঠানো হচ্ছে
    response.sendRedirect("admin_dashboard.jsp?page=orders");
%>