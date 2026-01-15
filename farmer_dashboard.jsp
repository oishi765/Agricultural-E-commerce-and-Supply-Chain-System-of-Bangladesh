<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Farmer Dashboard</title>
    <!-- Font Awesome & Google Fonts -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/farmer_style.css">
</head>
<body>
    <%
        // সেশন চেক (লগইন না থাকলে লগইন পেজে পাঠাবে)
        Integer farmerId = (Integer) session.getAttribute("farmerId");
        if (farmerId == null) {
            // টেস্টিংয়ের জন্য ডিফল্ট ১ রাখছি, প্রজেক্ট ফাইনালাইজ হলে নিচের লাইনটি আন-কমেন্ট করবেন
            farmerId = 1; 
            // response.sendRedirect("login.jsp");
        }

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        // ভেরিয়েবল ইনিশিয়ালাইজেশন
        String fullName = "Farmer";
        String phone = "N/A";
        String district = "N/A";
        String village = "N/A";
        String nid = "N/A";
        double farmSize = 0.0;
        double accountBalance = 0.0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); // পাসওয়ার্ড চেক করুন

            // ১. ফার্মার ইনফো আনা
            String sqlFarmer = "SELECT full_name, phone, district, village, nid, farm_size_decimal FROM farmer WHERE id = ?";
            pstmt = conn.prepareStatement(sqlFarmer);
            pstmt.setInt(1, farmerId);
            rs = pstmt.executeQuery();
            if(rs.next()){
                fullName = rs.getString("full_name");
                phone = rs.getString("phone");
                district = rs.getString("district");
                village = rs.getString("village");
                nid = rs.getString("nid");
                farmSize = rs.getDouble("farm_size_decimal");
            }
            rs.close();
            pstmt.close();

            // ২. অ্যাকাউন্ট ব্যালেন্স আনা
            String sqlAccount = "SELECT account_balance FROM account WHERE user_type = 'farmer' AND user_id = ?";
            pstmt = conn.prepareStatement(sqlAccount);
            pstmt.setInt(1, farmerId);
            rs = pstmt.executeQuery();
            if(rs.next()) {
                accountBalance = rs.getDouble("account_balance");
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if(rs!=null) rs.close();
            if(pstmt!=null) pstmt.close();
            if(conn!=null) conn.close();
        }
    %>

  <!-- Sidebar Navigation -->
    <div class="sidebar">
        <div class="logo">
            <h2><i class="fas fa-wheat"></i> AgriCom</h2>
        </div>
        <% String currentPage = "dashboard"; %>
        <ul>
            <li><a href="farmer_dashboard.jsp" class="<%= "dashboard".equals(currentPage) ? "active" : "" %>"><i class="fas fa-home"></i> <span>Dashboard</span></a></li>
            <li><a href="my_products.jsp" class="<%= "products".equals(currentPage) ? "active" : "" %>"><i class="fas fa-box-open"></i> <span>My Products</span></a></li>
            <li><a href="transactions.jsp" class="<%= "transactions".equals(currentPage) ? "active" : "" %>"><i class="fas fa-exchange-alt"></i> <span>Transactions</span></a></li>
            <li><a href="settings.jsp" class="<%= "settings".equals(currentPage) ? "active" : "" %>"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
        </ul>
        <div class="logout-section">
            <a href="logout.jsp" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </div>
        <ul>
            <li><a href="#" class="active"><i class="fas fa-home"></i> Dashboard</a></li>
            <li><a href="#"><i class="fas fa-box-open"></i> My Products</a></li>
            <li><a href="#"><i class="fas fa-exchange-alt"></i> Transactions</a></li>
            <li><a href="#"><i class="fas fa-cog"></i> Settings</a></li>
        </ul>
        <div class="logout-section">
            <a href="logout.jsp" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Header -->
        <header>
            <div class="welcome-text">
                <h1>Hello, <span><%= fullName %></span>!</h1>
                <p>Welcome back to your farm dashboard.</p>
            </div>
            <div class="user-profile">
                <img src="https://cdn-icons-png.flaticon.com/512/3024/3024608.png" alt="User">
            </div>
        </header>

        <!-- Info Cards Row -->
        <div class="cards-container">
            <div class="card balance-card">
                <div class="card-info">
                    <h3>Account Balance</h3>
                    <h2>৳ <%= new DecimalFormat("#,##,###.00").format(accountBalance) %></h2>
                </div>
                <div class="card-icon">
                    <i class="fas fa-wallet"></i>
                </div>
            </div>

            <div class="card size-card">
                <div class="card-info">
                    <h3>Farm Size</h3>
                    <h2><%= farmSize %> <small>Acres</small></h2>
                </div>
                <div class="card-icon">
                    <i class="fas fa-ruler-combined"></i>
                </div>
            </div>

            <div class="card location-card">
                <div class="card-info">
                    <h3>Location</h3>
                    <h4><%= village %>, <%= district %></h4>
                </div>
                <div class="card-icon">
                    <i class="fas fa-map-marker-alt"></i>
                </div>
            </div>
        </div>

        <!-- Detailed Sections Grid -->
        <div class="grid-section">
            
            <!-- Personal Details -->
            <div class="detail-box">
                <div class="box-header">
                    <h3><i class="fas fa-id-card"></i> Personal Details</h3>
                    <button class="edit-btn">Edit</button>
                </div>
                <div class="info-row">
                    <span><i class="fas fa-phone"></i> Phone:</span>
                    <strong><%= phone %></strong>
                </div>
                <div class="info-row">
                    <span><i class="fas fa-fingerprint"></i> NID:</span>
                    <strong><%= nid %></strong>
                </div>
                <div class="info-row">
                    <span><i class="fas fa-home"></i> Village:</span>
                    <strong><%= village %></strong>
                </div>
            </div>

            <!-- Weather Widget (Static Mockup) -->
            <div class="detail-box weather-box">
                <div class="box-header">
                    <h3><i class="fas fa-cloud-sun"></i> Weather Forecast</h3>
                </div>
                <div class="weather-content">
                    <i class="fas fa-sun big-icon"></i>
                    <div>
                        <h2>32°C</h2>
                        <p>Sunny, Ideal for harvesting</p>
                    </div>
                </div>
                <div class="weather-extra">
                    <span>Humidity: 45%</span> | <span>Wind: 12 km/h</span>
                </div>
            </div>

            <!-- Market Price Ticker -->
            <div class="detail-box market-box">
                 <div class="box-header">
                    <h3><i class="fas fa-chart-line"></i> Today's Market Price</h3>
                </div>
                <ul class="market-list">
                    <li><span><i class="fas fa-carrot"></i> Potato</span> <span class="price">৳25/kg</span></li>
                    <li><span><i class="fas fa-seedling"></i> Rice (Aman)</span> <span class="price">৳42/kg</span></li>
                    <li><span><i class="fas fa-pepper-hot"></i> Chili</span> <span class="price">৳120/kg</span></li>
                </ul>
            </div>

        </div>
    </div>
</body>
</html>