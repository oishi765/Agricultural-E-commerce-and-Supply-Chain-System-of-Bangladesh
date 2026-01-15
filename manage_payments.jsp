<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>

<div class="card">
    <div class="card-header">
        <h3>All Payments</h3>
    </div>
    <div class="card-body full-width-table">
        <table>
            <thead>
                <tr>
                    <td>Payment ID</td>
                    <td>Order ID</td>
                    <td>Buyer Name</td>
                    <td>Amount</td>
                    <td>Method</td>
                    <td>Status</td>
                    <td>Paid At</td>
                </tr>
            </thead>
            <tbody>
                 <%
                    Connection conn = null;
                    Statement stmt = null;
                    ResultSet rs = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); // *** পাসওয়ার্ড দিন ***
                        
                        String sql = "SELECT p.id, p.order_id, b.full_name as buyer_name, p.amount, p.method, p.status, p.paid_at " +
                                     "FROM payment p " +
                                     "JOIN orders o ON p.order_id = o.id " +
                                     "JOIN buyer b ON o.buyer_id = b.id " +
                                     "ORDER BY p.id DESC";
                        stmt = conn.createStatement();
                        rs = stmt.executeQuery(sql);
                        
                        DecimalFormat formatter = new DecimalFormat("#,##,###.00");
                        SimpleDateFormat sdf = new SimpleDateFormat("dd MMM, yyyy");

                        while(rs.next()){
                            Timestamp paidAt = rs.getTimestamp("paid_at");
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getInt("order_id") %></td>
                    <td><%= rs.getString("buyer_name") %></td>
                    <td>৳ <%= formatter.format(rs.getDouble("amount")) %></td>
                    <td><%= rs.getString("method") %></td>
                    <td><span class="status-pill <%= rs.getString("status").toLowerCase() %>"><%= rs.getString("status") %></span></td>
                    <td><%= (paidAt != null) ? sdf.format(paidAt) : "N/A" %></td>
                </tr>
                 <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (conn != null) conn.close();
                    }
                %>
            </tbody>
        </table>
        <style>.status-pill.paid{background:#28a745;} .status-pill.pending{background:#ffc107; color:#333;} .status-pill.failed{background:#dc3545;}</style>
    </div>
</div>
            
            