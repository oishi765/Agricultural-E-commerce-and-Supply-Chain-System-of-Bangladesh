<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>

<div class="card">
    <div class="card-header">
        <h3>Inventory Status</h3>
    </div>
    <div class="card-body full-width-table">
        <table>
            <thead>
                <tr>
                    <td>Stock ID</td>
                    <td>Product Name</td>
                    <td>Warehouse</td>
                    <td>Quantity</td>
                    <td>Last Updated</td>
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
                        
                        String sql = "SELECT i.id, p.name as product_name, w.name as warehouse_name, i.quantity, i.last_updated " +
                                     "FROM inventory i " +
                                     "JOIN product p ON i.product_id = p.id " +
                                     "JOIN warehouse w ON i.warehouse_id = w.id " +
                                     "ORDER BY i.last_updated DESC";
                        stmt = conn.createStatement();
                        rs = stmt.executeQuery(sql);
                        SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");

                        while(rs.next()){
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("product_name") %></td>
                    <td><%= rs.getString("warehouse_name") %></td>
                    <td><%= rs.getInt("quantity") %></td>
                    <td><%= sdf.format(rs.getTimestamp("last_updated")) %></td>
                    <td>
                        <a href="#" class="action-btn edit"><i class="fas fa-pencil-alt"></i></a>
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