<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // Security Check
    if (session.getAttribute("username") == null || !"buyer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return; 
    }

    String username = (String) session.getAttribute("username");

    // Database connection details
    String dbUrl = "jdbc:mysql://localhost:3306/oishi8622";
    String dbUser = "root";
    String dbPassword = "oishi123";

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    String fullName = "", email = "", phone = "", city = "", village = "", createdAt = "";
    String errorMessage = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);

        String sql = "SELECT full_name, email, phone, city, village, DATE_FORMAT(created_at, '%d %M, %Y') as join_date FROM buyer WHERE username = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, username);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            fullName = rs.getString("full_name");
            email = rs.getString("email");
            phone = rs.getString("phone");
            city = rs.getString("city");
            village = rs.getString("village");
            createdAt = rs.getString("join_date");
        } else {
            errorMessage = "Could not find profile information for this user.";
        }
    } catch (Exception e) {
        e.printStackTrace();
        errorMessage = "Error connecting to the database. Please check your connection details.";
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - <%= fullName %></title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">

    <!-- *** সম্পূর্ণ CSS কোড এখানে যুক্ত করা হয়েছে *** -->
    <style>
        /* বেসিক স্টাইল এবং ব্যাকগ্রাউন্ড */
        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(120deg, #fdfbfb 0%, #ebedee 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
            box-sizing: border-box;
        }

        /* মূল প্রোফাইল কার্ড */
        .profile-container {
            background-color: #ffffff;
            border-radius: 25px;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.12);
            width: 100%;
            max-width: 700px;
            overflow: hidden;
            text-align: center;
            transition: transform 0.4s ease, box-shadow 0.4s ease;
            border: 1px solid #e0e0e0;
        }

        .profile-container:hover {
            transform: translateY(-12px);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.18);
        }

        /* উপরের আকর্ষণীয় হেডার */
        .profile-header {
            background: linear-gradient(135deg, #09203f 0%, #537895 100%);
            color: white;
            padding: 50px 30px;
            position: relative;
        }

        .profile-header .avatar {
            width: 120px;
            height: 120px;
            background: white;
            color: #09203f;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 20px;
            border: 6px solid rgba(255, 255, 255, 0.3);
            font-size: 60px;
            font-family: 'Playfair Display', serif;
        }

        .profile-header h1 {
            font-family: 'Playfair Display', serif;
            margin: 0;
            font-size: 42px;
            font-weight: 700;
        }

        .profile-header p {
            margin: 8px 0 0;
            font-size: 18px;
            opacity: 0.8;
            font-weight: 300;
        }

        /* তথ্যের অংশ */
        .profile-details {
            padding: 40px 50px;
            text-align: left;
        }

        .profile-details h2 {
            color: #333;
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            margin-top: 0;
            margin-bottom: 30px;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 15px;
            font-weight: 700;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 10px; /* Added padding for better spacing */
            font-size: 18px;
            border-bottom: 1px solid #f0f0f0;
            transition: background-color 0.3s ease;
        }

        .info-item:hover {
            background-color: #fafcff;
        }

        .info-item:last-child {
            border-bottom: none;
        }

        .info-item .label {
            font-weight: 500;
            color: #555;
        }

        .info-item .value {
            color: #222;
            font-weight: 400;
            text-align: right;
        }

        /* নিচের ফুটার এবং বাটন */
        .profile-footer {
            background-color: #f8f9fa;
            padding: 30px;
            border-top: 1px solid #e9ecef;
        }

        .back-button {
            display: inline-block;
            background: linear-gradient(135deg, #537895, #09203f);
            color: white;
            padding: 15px 35px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 500;
            font-size: 16px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .back-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        /* Error Message Display */
        .error-display {
            padding: 50px;
            text-align: center;
        }
        .error-display h2 {
            font-family: 'Playfair Display', serif;
            color: #c0392b;
        }
        .error-display p {
            font-size: 18px;
            color: #555;
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <% if (!errorMessage.isEmpty()) { %>
            <div class="error-display">
                <h2>Something Went Wrong</h2>
                <p><%= errorMessage %></p>
                <a href="buyer_dashboard.jsp" class="back-button">Go Back</a>
            </div>
        <% } else { %>
            <div class="profile-header">
                <div class="avatar">
                    <span><%= fullName.isEmpty() ? "U" : fullName.charAt(0) %></span>
                </div>
                <h1><%= fullName %></h1>
                <p>@<%= username %></p>
            </div>
            <div class="profile-details">
                <h2>Account Information</h2>
                <div class="info-item">
                    <span class="label">Email Address</span>
                    <span class="value"><%= email %></span>
                </div>
                <div class="info-item">
                    <span class="label">Phone Number</span>
                    <span class="value"><%= phone %></span>
                </div>
                <div class="info-item">
                    <span class="label">City</span>
                    <span class="value"><%= city %></span>
                </div>
                <div class="info-item">
                    <span class="label">Village / Area</span>
                    <span class="value"><%= village %></span>
                </div>
                 <div class="info-item">
                    <span class="label">Member Since</span>
                    <span class="value"><%= createdAt %></span>
                </div>
            </div>
            <div class="profile-footer">
                <a href="buyer_dashboard.jsp" class="back-button">Back to Dashboard</a>
            </div>
        <% } %>
    </div>
</body>
</html>