<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transactions - Farmer Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/farmer_style.css">
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="logo">
            <h2><i class="fas fa-wheat"></i> AgriCom</h2>
        </div>
        <% String currentPage = "transactions"; %>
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

    <!-- Main Content -->
    <div class="main-content">
        <header><h1><i class="fas fa-exchange-alt"></i> My Transactions</h1></header>
        <%
            Integer farmerId = (Integer) session.getAttribute("farmerId");
            if (farmerId == null) farmerId = 1; // Default for testing
            double accountBalance = 0.0;
            Connection conn = null; PreparedStatement pstmt = null; ResultSet rs = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
                pstmt = conn.prepareStatement("SELECT account_balance FROM account WHERE user_type='farmer' AND user_id=?");
                pstmt.setInt(1, farmerId);
                rs = pstmt.executeQuery();
                if(rs.next()) accountBalance = rs.getDouble("account_balance");
            } catch(Exception e){ e.printStackTrace(); }
        %>
        <div class="cards-container">
             <div class="card balance-card">
                <div class="card-info">
                    <h3>Current Balance</h3>
                    <h2>৳ <%= new DecimalFormat("#,##,###.00").format(accountBalance) %></h2>
                </div>
                <div class="card-icon"><i class="fas fa-wallet"></i></div>
            </div>
        </div>
        
        <div class="detail-box full-width">
             <div class="box-header"><h3>Recent Transaction History (Demo)</h3></div>
             <div class="table-container">
                <table>
                    <thead>
                        <tr><th>Date</th><th>Description</th><th>Amount</th><th>Status</th></tr>
                    </thead>
                    <tbody>
                        <tr><td>2025-11-14</td><td>Sale of BR-28 Rice (Aman)</td><td class="amount-in">+ ৳5,500.00</td><td><span class="status-completed">Completed</span></td></tr>
                        <tr><td>2025-11-12</td><td>Purchase of Urea Fertilizer</td><td class="amount-out">- ৳1,400.00</td><td><span class="status-completed">Completed</span></td></tr>
                        <tr><td>2025-11-10</td><td>Govt. Subsidy Credit</td><td class="amount-in">+ ৳2,000.00</td><td><span class="status-completed">Completed</span></td></tr>
                        <tr><td>2025-11-08</td><td>Withdrawal</td><td class="amount-out">- ৳3,000.00</td><td><span class="status-pending">Pending</span></td></tr>
                    </tbody>
                </table>
                <p class="note">Note: This is a sample transaction list. A dedicated transaction table is needed for real data.</p>
             </div>
        </div>
    </div>
</body>
</html>