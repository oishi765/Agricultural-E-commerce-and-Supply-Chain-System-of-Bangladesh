<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>
<%
    // সেশন থেকে আইডি নিন
    Integer farmerId = (Integer) session.getAttribute("farmerId");
    if (farmerId == null) {
        farmerId = 1; // টেস্টিংয়ের জন্য
    }

    String updateMessage = null;
    String messageType = "success";

    // যদি ফর্ম সাবমিট করা হয় (POST request)
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            // ফর্ম থেকে ডেটা নিন
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String district = request.getParameter("district");
            String village = request.getParameter("village");

            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
            
            String sql = "UPDATE farmer SET full_name=?, phone=?, district=?, village=? WHERE id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, fullName);
            pstmt.setString(2, phone);
            pstmt.setString(3, district);
            pstmt.setString(4, village);
            pstmt.setInt(5, farmerId);

            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {
                updateMessage = "Profile updated successfully!";
            } else {
                updateMessage = "Error: Could not update profile.";
                messageType = "error";
            }
        } catch (Exception e) {
            updateMessage = "An error occurred: " + e.getMessage();
            messageType = "error";
            e.printStackTrace();
        } finally {
            if(pstmt!=null) pstmt.close();
            if(conn!=null) conn.close();
        }
    }

    // ফার্মারের বর্তমান ডেটা দেখানোর জন্য
    String currentFullName = "", currentPhone = "", currentDistrict = "", currentVillage = "";
    Connection connGet = null; PreparedStatement pstmtGet = null; ResultSet rsGet = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        connGet = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
        pstmtGet = connGet.prepareStatement("SELECT full_name, phone, district, village FROM farmer WHERE id=?");
        pstmtGet.setInt(1, farmerId);
        rsGet = pstmtGet.executeQuery();
        if(rsGet.next()){
            currentFullName = rsGet.getString("full_name");
            currentPhone = rsGet.getString("phone");
            currentDistrict = rsGet.getString("district");
            currentVillage = rsGet.getString("village");
        }
    } catch(Exception e){ e.printStackTrace(); } finally {
        if(rsGet!=null) rsGet.close(); if(pstmtGet!=null) pstmtGet.close(); if(connGet!=null) connGet.close();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Settings - Farmer Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/farmer_style.css">
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="logo"><h2><i class="fas fa-wheat"></i> AgriCom</h2></div>
        <% String currentPage = "settings"; %>
        <ul>
            <li><a href="farmer_dashboard.jsp" class="<%= "dashboard".equals(currentPage) ? "active" : "" %>"><i class="fas fa-home"></i> <span>Dashboard</span></a></li>
            <li><a href="my_products.jsp" class="<%= "products".equals(currentPage) ? "active" : "" %>"><i class="fas fa-box-open"></i> <span>My Products</span></a></li>
            <li><a href="transactions.jsp" class="<%= "transactions".equals(currentPage) ? "active" : "" %>"><i class="fas fa-exchange-alt"></i> <span>Transactions</span></a></li>
            <li><a href="settings.jsp" class="<%= "settings".equals(currentPage) ? "active" : "" %>"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
        </ul>
        <div class="logout-section"><a href="logout.jsp" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a></div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <header><h1><i class="fas fa-cog"></i> Profile Settings</h1></header>
        <div class="detail-box full-width">
            <div class="box-header"><h3>Update Your Information</h3></div>
            
            <% if(updateMessage != null) { %>
                <div class="alert <%= messageType %>"><%= updateMessage %></div>
            <% } %>

            <form class="settings-form" method="POST" action="settings.jsp">
                <div class="form-group">
                    <label for="fullName"><i class="fas fa-user"></i> Full Name</label>
                    <input type="text" id="fullName" name="fullName" value="<%= currentFullName %>" required>
                </div>
                <div class="form-group">
                    <label for="phone"><i class="fas fa-phone"></i> Phone Number</label>
                    <input type="text" id="phone" name="phone" value="<%= currentPhone %>" required>
                </div>
                <div class="form-group">
                    <label for="district"><i class="fas fa-map-marker-alt"></i> District</label>
                    <input type="text" id="district" name="district" value="<%= currentDistrict %>" required>
                </div>
                 <div class="form-group">
                    <label for="village"><i class="fas fa-home"></i> Village</label>
                    <input type="text" id="village" name="village" value="<%= currentVillage %>" required>
                </div>
                <button type="submit" class="submit-btn"><i class="fas fa-save"></i> Save Changes</button>
            </form>
        </div>
    </div>
</body>
</html>