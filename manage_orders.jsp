<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>

<div class="card">
    <div class="card-header">
        <h3>All Orders</h3>
        <div>
             <input type="search" placeholder="Search order..." class="search-input"/>
             <button class="add-new-btn">+ Add New</button>
        </div>
    </div>
    <div class="card-body full-width-table">
        <table>
            <thead>
                <tr>
                    <td>Order ID</td>
                    <td>Buyer Name</td>
                    <td>Total Amount</td>
                    <td>Status</td>
                    <td>Order Date</td>
                    <td>Shipping Address</td>
                    <td>Actions</td>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    Statement stmt = null;
                    ResultSet rs = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        // *** নিচের লাইনে "your_password" এর জায়গায় আপনার আসল ডাটাবেস পাসওয়ার্ডটি দিন ***
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
                        
                        // ডাটাবেস থেকে সব অর্ডার এবং সংশ্লিষ্ট ক্রেতার নাম আনা হচ্ছে
                        String sql = "SELECT o.id, o.total_amount, o.status, o.created_at, o.shipping_address, b.full_name " +
                                     "FROM orders o JOIN buyer b ON o.buyer_id = b.id ORDER BY o.id DESC";
                        stmt = conn.createStatement();
                        rs = stmt.executeQuery(sql);

                        // সংখ্যা এবং তারিখ ফরম্যাট করার জন্য
                        DecimalFormat formatter = new DecimalFormat("#,##,###.00");
                        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

                        // লুপ চালিয়ে টেবিলের প্রতিটি রো তৈরি করা হচ্ছে
                        while(rs.next()){
                            int orderId = rs.getInt("id");
                            String buyerName = rs.getString("full_name");
                            double totalAmount = rs.getDouble("total_amount");
                            String status = rs.getString("status");
                            String orderDate = sdf.format(rs.getTimestamp("created_at"));
                            String shippingAddress = rs.getString("shipping_address");
                            
                            // স্ট্যাটাসের জন্য CSS ক্লাস সেট করা হচ্ছে
                            String statusClass = status.toLowerCase();
                %>
                <tr>
                    <td><%= orderId %></td>
                    <td><%= buyerName %></td>
                    <td>৳ <%= formatter.format(totalAmount) %></td>
                    <td><span class="status-pill <%= statusClass %>"><%= status %></span></td>
                    <td><%= orderDate %></td>
                    <td><%= shippingAddress %></td>
                    <td>
                        <%-- অ্যাকশন বাটনগুলোকে `<a>` (লিঙ্ক) ট্যাগে পরিবর্তন করা হয়েছে --%>
                        
                        <%-- View বাটন (এখনো কোনো কাজ দেওয়া হয়নি) --%>
                        <a href="#" class="action-btn view"><i class="fas fa-eye"></i></a>
                        
                        <%-- Edit বাটনটি এখন edit_order পেজে লিঙ্ক করবে --%>
                        <a href="admin_dashboard.jsp?page=edit_order&id=<%= orderId %>" class="action-btn edit"><i class="fas fa-pencil-alt"></i></a>
                        
                        <%-- Delete বাটনটি delete_order.jsp পেজকে কল করবে --%>
                        <a href="delete_order.jsp?id=<%= orderId %>" class="action-btn delete" onclick="return confirm('Are you sure you want to delete this order?');"><i class="fas fa-trash"></i></a>
                    </td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        // ডাটাবেস কানেকশন এবং অন্যান্য রিসোর্স বন্ধ করা হচ্ছে
                        if (rs != null) try { rs.close(); } catch (SQLException e) {}
                        if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
                        if (conn != null) try { conn.close(); } catch (SQLException e) {}
                    }
                %>
            </tbody>
        </table>
    </div>
</div>