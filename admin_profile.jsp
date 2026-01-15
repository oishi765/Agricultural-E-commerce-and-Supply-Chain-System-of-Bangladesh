<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    // লগইন করার সময় সেশনে যে adminId সেট করা হয়েছিল, সেটি এখানে আনা হচ্ছে
    // যদি সেশনে না থাকে, তাহলে একটি ডিফল্ট আইডি 1 ব্যবহার করা হচ্ছে (শুধুমাত্র পরীক্ষার জন্য)
    Integer adminId = (Integer) session.getAttribute("adminId");
    if (adminId == null) {
        adminId = 1; // ডিফল্ট অ্যাডমিন আইডি 1 (evana_oishi)
    }

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    String fullName = "N/A";
    String username = "N/A";
    String email = "N/A";
    String phone = "N/A";
    String createdAt = "N/A";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        // *** নিচের লাইনে "your_password" এর জায়গায় আপনার আসল ডাটাবেস পাসওয়ার্ডটি দিন ***
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root","oishi123"); 

        String sql = "SELECT full_name, username, email, phone, created_at FROM admin WHERE id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, adminId);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            fullName = rs.getString("full_name");
            username = rs.getString("username");
            email = rs.getString("email");
            phone = rs.getString("phone");
            
            Timestamp ts = rs.getTimestamp("created_at");
            if (ts != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("dd MMMM, yyyy");
                createdAt = sdf.format(ts);
            }
        }

    } catch (Exception e) {
        e.printStackTrace(); // কোনো সমস্যা হলে সার্ভার কনসোলে এরর দেখাবে
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>

<div class="card profile-card">
    <div class="card-header">
        <h3>My Profile</h3>
        <button class="add-new-btn"><i class="fas fa-pencil-alt"></i> Edit Profile</button>
    </div>
    <div class="card-body">
     
         <%-- নিচের নতুন কোডটি পেস্ট করুন --%>
<div class="profile-details">
    <p>
        <strong><i class="fas fa-user"></i> Full Name:</strong>
        <span><%= fullName %></span>
    </p>
    <p>
        <strong><i class="fas fa-user-tag"></i> Username:</strong>
        <span><%= username %></span>
    </p>
    <p>
        <strong><i class="fas fa-envelope"></i> Email Address:</strong>
        <span><%= email %></span>
    </p>
    <p>
        <strong><i class="fas fa-phone-alt"></i> Phone Number:</strong>
        <span><%= phone %></span>
    </p>
    <p>
        <strong><i class="fas fa-calendar-alt"></i> Member Since:</strong>
        <span><%= createdAt %></span>
    </p>
</div>
        </div>
    
</div>

<%-- প্রোফাইল পেজের জন্য কিছু অতিরিক্ত স্টাইল --%>
<style>
    .profile-card {
        max-width: 800px;
        margin: auto;
    }
    .profile-details p {
        display: flex;
        justify-content: space-between;
        padding: 1rem 0;
        margin: 0;
        font-size: 1rem;
    }
    .profile-details p strong {
        color: #555;
    }
    .profile-details p span {
        color: #333;
        font-weight: 500;
    }
    .profile-details hr {
        border: none;
        border-top: 1px solid #f0f0f0;
    }
</style>