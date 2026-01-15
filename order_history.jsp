<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>

<%
    // Security Check
    if (session.getAttribute("username") == null || !"buyer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    String username = (String) session.getAttribute("username");
    
    // Database Connection Details
    String dbUrl = "jdbc:mysql://localhost:3306/oishi8622";
    String dbUser = "root";
    String dbPassword = "oishi123";

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    int buyerId = -1;
    String errorMessage = "";
    ArrayList<HashMap<String, String>> orders = new ArrayList<>();

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);

        // Step 1: Get buyer ID from username
        String buyerIdSql = "SELECT id FROM buyer WHERE username = ?";
        pstmt = conn.prepareStatement(buyerIdSql);
        pstmt.setString(1, username);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            buyerId = rs.getInt("id");
        } else {
            errorMessage = "Could not find the user."; // Simplified error message
        }
        rs.close();
        pstmt.close();

        // Step 2: Get orders only if a valid buyerId was found
        if (buyerId != -1) {
            String ordersSql = "SELECT id, total_amount, status, DATE_FORMAT(created_at, '%d %M, %Y') as order_date, shipping_address FROM orders WHERE buyer_id = ? ORDER BY created_at DESC";
            pstmt = conn.prepareStatement(ordersSql);
            pstmt.setInt(1, buyerId);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                HashMap<String, String> order = new HashMap<>();
                order.put("id", rs.getString("id"));
                order.put("total_amount", String.format("%.2f", rs.getDouble("total_amount")));
                order.put("status", rs.getString("status"));
                order.put("order_date", rs.getString("order_date"));
                order.put("shipping_address", rs.getString("shipping_address"));
                orders.add(order);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
        errorMessage = "An error occurred while fetching data.";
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
    <title>My Order History</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body{font-family:'Poppins',sans-serif;background-color:#f4f7f6;margin:0;padding:20px;color:#333}.order-history-container{max-width:900px;margin:20px auto}h1{font-size:36px;font-weight:700;color:#2C7A4B;text-align:center;margin-bottom:40px}.order-card{background-color:#fff;border-radius:15px;box-shadow:0 8px 25px rgba(0,0,0,.08);margin-bottom:25px;overflow:hidden;transition:transform .3s ease,box-shadow .3s ease;border-left:6px solid #2C7A4B}.order-card:hover{transform:translateY(-5px);box-shadow:0 12px 35px rgba(44,122,75,.15)}.card-header{background-color:#f8f9fa;padding:15px 25px;display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid #e9ecef}.order-id{font-size:20px;font-weight:600;color:#333}.order-date{font-size:14px;color:#666}.card-body{padding:25px}.info-row{display:flex;justify-content:space-between;margin-bottom:15px;font-size:16px;flex-wrap:wrap}.info-row:last-child{margin-bottom:0}.label{font-weight:500;color:#555;margin-right:15px}.value{color:#333;text-align:right}.amount{font-weight:600;font-size:18px;color:#2C7A4B}.card-footer{padding:15px 25px;background-color:#f8f9fa;text-align:right}.status{padding:6px 15px;border-radius:20px;font-size:13px;font-weight:600;color:#fff;text-transform:uppercase;letter-spacing:.5px}.status-delivered{background-color:#27ae60}.status-shipped{background-color:#2980b9}.status-confirmed{background-color:#8e44ad}.status-pending{background-color:#f39c12}.status-cancelled{background-color:#c0392b}.status-default{background-color:#7f8c8d}.message-box{text-align:center;padding:60px 20px;background-color:#fff;border-radius:15px;box-shadow:0 8px 25px rgba(0,0,0,.08)}.message-box h2{font-size:24px;margin-bottom:10px}.browse-button{display:inline-block;margin-top:20px;padding:12px 30px;background-color:#2C7A4B;color:#fff;text-decoration:none;border-radius:8px;font-weight:600;transition:background-color .3s ease}.browse-button:hover{background-color:#225e3a}.footer-nav{text-align:center;margin-top:40px}.back-to-dashboard{text-decoration:none;color:#e74c3c;font-weight:600;background-color:#fff;padding:12px 25px;border-radius:8px;border:1px solid #ffebee;transition:all .3s ease}.back-to-dashboard:hover{background-color:#e74c3c;color:#fff;border-color:#e74c3c}
    </style>
</head>
<body>

<div class="order-history-container">
    
    <h1>My Order History</h1>

    <% if (!errorMessage.isEmpty()) { %>
        <div class="message-box">
             <h2>Oops! Something went wrong.</h2>
             <p><%= errorMessage %></p>
        </div>
    <% } else if (orders.isEmpty()) { %>
        <div class="message-box">
            <h2>You haven't placed any orders yet.</h2>
            <p>All your future orders will be shown here.</p>
            <a href="product_list.jsp" class="browse-button">Start Shopping</a>
        </div>
    <% } else { %>
        <% for (HashMap<String, String> order : orders) { 
            String status = order.get("status");
            String statusClass = "status-" + status.toLowerCase();
        %>
            <div class="order-card">
                <div class="card-header">
                    <div class="order-id">Order #<%= order.get("id") %></div>
                    <div class="order-date"><%= order.get("order_date") %></div>
                </div>
                <div class="card-body">
                    <div class="info-row">
                        <span class="label">Total Amount:</span>
                        <span class="value amount">BDT <%= order.get("total_amount") %></span>
                    </div>
                    <div class="info-row">
                        <span class="label">Shipping Address:</span>
                        <span class="value"><%= order.get("shipping_address") %></span>
                    </div>
                </div>
                <div class="card-footer">
                    <span class="status <%= statusClass %>"><%= status.substring(0, 1).toUpperCase() + status.substring(1) %></span>
                </div>
            </div>
        <% } %>
    <% } %>

    <div class="footer-nav">
        <a href="buyer_dashboard.jsp" class="back-to-dashboard">Back to Dashboard</a>
    </div>

</div>

</body>
</html>