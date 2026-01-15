<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // Database connection details
    String dbUrl = "jdbc:mysql://localhost:3306/oishi8622";
    String dbUser = "root";
    String dbPassword = "oishi123"; // *** আপনার ডাটাবেস পাসওয়ার্ড দিন ***

    // কোন কাজটি করতে হবে তা URL থেকে নেওয়া হচ্ছে (add, update, or delete)
    String action = request.getParameter("action");

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);

        // Add a new category
        if ("add".equals(action)) {
            String name = request.getParameter("name");
            String description = request.getParameter("description");

            String sql = "INSERT INTO category (name, description) VALUES (?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, description);
            pstmt.executeUpdate();
        } 
        
        // Update an existing category
        else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            
            String sql = "UPDATE category SET name = ?, description = ? WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, description);
            pstmt.setInt(3, id);
            pstmt.executeUpdate();
        } 
        
        // Delete a category
        else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            
            // Foreign Key Constraint এরর এড়ানোর জন্য প্রথমে product টেবিল আপডেট করা যেতে পারে
            // আপাতত আমরা সরাসরি ডিলিট করছি
            String sql = "DELETE FROM category WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }

    // সব কাজ শেষে Manage Categories পেজে ফেরত পাঠানো হচ্ছে
    response.sendRedirect("admin_dashboard.jsp?page=categories");
%>