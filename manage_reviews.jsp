<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>

<div class="card">
    <div class="card-header">
        <h3>Product Reviews</h3>
    </div>
    <div class="card-body full-width-table">
        <table>
            <thead>
                <tr>
                    <td>Review ID</td>
                    <td>Product Name</td>
                    <td>Buyer Name</td>
                    <td>Rating</td>
                    <td>Comment</td>
                    <td>Date</td>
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
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); // *** পাসওয়ার্ড দিন ***
                        
                        String sql = "SELECT r.id, p.name as product_name, b.full_name as buyer_name, r.rating, r.comment, r.created_at " +
                                     "FROM review r " +
                                     "JOIN product p ON r.product_id = p.id " +
                                     "JOIN buyer b ON r.buyer_id = b.id " +
                                     "ORDER BY r.created_at DESC";
                        stmt = conn.createStatement();
                        rs = stmt.executeQuery(sql);
                        SimpleDateFormat sdf = new SimpleDateFormat("dd MMM, yyyy");

                        while(rs.next()){
                           int rating = rs.getInt("rating");
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("product_name") %></td>
                    <td><%= rs.getString("buyer_name") %></td>
                    <td style="color: #ffc107;">
                        <% for(int i = 0; i < rating; i++) { %><i class="fas fa-star"></i><% } %>
                        <% for(int i = rating; i < 5; i++) { %><i class="far fa-star"></i><% } %>
                    </td>
                    <td><%= rs.getString("comment") %></td>
                    <td><%= sdf.format(rs.getTimestamp("created_at")) %></td>
                    <td>
                        <a href="#" class="action-btn delete"><i class="fas fa-trash"></i></a>
                    </td>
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
    </div>
</div>
            