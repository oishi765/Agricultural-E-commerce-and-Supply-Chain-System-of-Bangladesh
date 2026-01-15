<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    // Database connection details
    String dbUrl = "jdbc:mysql://localhost:3306/oishi8622";
    String dbUser = "root";
    String dbPassword = "oishi123"; // *** Ekhane apnar database password din ***

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    // Card-er jonno variable gulo declare kora hocche
    int totalOrders = 0;
    double totalRevenue = 0;
    int totalUsers = 0;
    int pendingOrders = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
        stmt = conn.createStatement();

        // Query 1: Total Orders count kora
        rs = stmt.executeQuery("SELECT COUNT(id) FROM orders");
        if (rs.next()) {
            totalOrders = rs.getInt(1);
        }

        // Query 2: Total Revenue ber kora (cancelled order chara)
        rs = stmt.executeQuery("SELECT SUM(total_amount) FROM orders WHERE status != 'cancelled'");
        if (rs.next()) {
            totalRevenue = rs.getDouble(1);
        }

        // Query 3: Total Users count kora (buyer, supplier, farmer)
        int buyerCount = 0, supplierCount = 0, farmerCount = 0;
        rs = stmt.executeQuery("SELECT COUNT(id) FROM buyer");
        if (rs.next()) buyerCount = rs.getInt(1);
        
        rs = stmt.executeQuery("SELECT COUNT(id) FROM supplier");
        if (rs.next()) supplierCount = rs.getInt(1);

        rs = stmt.executeQuery("SELECT COUNT(id) FROM farmer");
        if (rs.next()) farmerCount = rs.getInt(1);
        
        totalUsers = buyerCount + supplierCount + farmerCount;


        // Query 4: Pending Orders count kora
        rs = stmt.executeQuery("SELECT COUNT(id) FROM orders WHERE status = 'pending'");
        if (rs.next()) {
            pendingOrders = rs.getInt(1);
        }

    } catch (Exception e) {
        e.printStackTrace();
    } 
    
    // Revenue format korar jonno
    DecimalFormat formatter = new DecimalFormat("#,##,###.00");
    String formattedRevenue = formatter.format(totalRevenue);
%>

<div class="cards-container">
    <div class="card">
        <div>
            <h1><%= totalOrders %></h1>
            <span>Total Orders</span>
        </div>
        <div>
            <i class="fas fa-shopping-bag"></i>
        </div>
    </div>
    <div class="card">
        <div>
            <h1>৳ <%= formattedRevenue %></h1>
            <span>Total Revenue</span>
        </div>
        <div>
            <i class="fas fa-money-bill-wave"></i>
        </div>
    </div>
    <div class="card">
        <div>
            <h1><%= totalUsers %></h1>
            <span>Total Users</span>
        </div>
        <div>
            <i class="fas fa-user-friends"></i>
        </div>
    </div>
    <div class="card">
        <div>
            <h1><%= pendingOrders %></h1>
            <span>Pending Orders</span>
        </div>
        <div>
            <i class="fas fa-hourglass-half"></i>
        </div>
    </div>
</div>

<!-- Recent Orders Table -->
<div class="recent-grid">
    <div class="card">
        <div class="card-header">
            <h3>Recent Orders</h3>
            <a href="?page=orders"><button>See all <i class="fas fa-arrow-right"></i></button></a>
        </div>
        <div class="card-body">
            <table>
                <thead>
                    <tr>
                        <td>Buyer Name</td>
                        <td>Total Amount</td>
                        <td>Status</td>
                        <td>Date</td>
                    </tr>
                </thead>
                <tbody>
                    <%
                        PreparedStatement pstmtRecent = null;
                        ResultSet rsRecent = null;
                        try {
                            // Query 5: Sobcheye notun 5ti order ber kora
                            // Buyer table er sathe JOIN kore buyer er naam ana hocche
                            String recentOrdersSql = "SELECT o.total_amount, o.status, o.created_at, b.full_name " +
                                                     "FROM orders o JOIN buyer b ON o.buyer_id = b.id " +
                                                     "ORDER BY o.created_at DESC LIMIT 5";
                            pstmtRecent = conn.prepareStatement(recentOrdersSql);
                            rsRecent = pstmtRecent.executeQuery();

                            while (rsRecent.next()) {
                                String buyerName = rsRecent.getString("full_name");
                                double amount = rsRecent.getDouble("total_amount");
                                String status = rsRecent.getString("status");
                                Timestamp orderDateTs = rsRecent.getTimestamp("created_at");

                                // Date format kora hocche
                                SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
                                String orderDate = sdf.format(orderDateTs);

                                // Status er upor ভিত্তি করে CSS class deya hocche
                                String statusClass = "";
                                switch (status.toLowerCase()) {
                                    case "delivered": statusClass = "delivered"; break;
                                    case "shipped": statusClass = "shipped"; break;
                                    case "confirmed": statusClass = "confirmed"; break;
                                    case "pending": statusClass = "pending"; break;
                                    case "cancelled": statusClass = "cancelled"; break;
                                }
                    %>
                    <tr>
                        <td><%= buyerName %></td>
                        <td>৳ <%= formatter.format(amount) %></td>
                        <td><span class="status-pill <%= statusClass %>"><%= status %></span></td>
                        <td><%= orderDate %></td>
                    </tr>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            // Shob resource close kora hocche
                            if (rsRecent != null) rsRecent.close();
                            if (pstmtRecent != null) pstmtRecent.close();
                            if (rs != null) rs.close();
                            if (stmt != null) stmt.close();
                            if (conn != null) conn.close();
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>