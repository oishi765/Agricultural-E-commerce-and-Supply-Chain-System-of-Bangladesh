<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>

<div class="card">
    <div class="card-header">
        <h3>All Products</h3>
        <div>
             <input type="search" placeholder="Search product..." class="search-input"/>
             <%-- এই বাটনটি নতুন প্রোডাক্ট যোগ করার পেজে নিয়ে যাবে --%>
             <a href="admin_dashboard.jsp?page=add_product"><button class="add-new-btn">+ Add New Product</button></a>
        </div>
    </div>
    <div class="card-body full-width-table">
        <table>
            <thead>
                <tr>
                    <td>Product ID</td>
                    <td>Product Name</td>
                    <td>Category</td>
                    <td>Supplier</td>
                    <td>Price</td>
                    <td>Unit</td>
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
                        // *** আপনার পাসওয়ার্ড দিন ***
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
                        
                        // প্রোডাক্ট, ক্যাটাগরি এবং সাপ্লায়ার টেবিল থেকে তথ্য আনা হচ্ছে
                        String sql = "SELECT p.id, p.name, p.price, p.unit, c.name as category_name, s.company_name as supplier_name " +
                                     "FROM product p " +
                                     "JOIN category c ON p.category_id = c.id " +
                                     "LEFT JOIN supplier s ON p.supplier_id = s.id " +
                                     "ORDER BY p.id DESC";
                        stmt = conn.createStatement();
                        rs = stmt.executeQuery(sql);

                        DecimalFormat formatter = new DecimalFormat("#,##,###.00");

                        while(rs.next()){
                            int productId = rs.getInt("id");
                            String productName = rs.getString("name");
                            String categoryName = rs.getString("category_name");
                            String supplierName = rs.getString("supplier_name");
                            double price = rs.getDouble("price");
                            String unit = rs.getString("unit");
                %>
                <tr>
                    <td><%= productId %></td>
                    <td><%= productName %></td>
                    <td><%= categoryName %></td>
                    <td><%= (supplierName != null) ? supplierName : "N/A" %></td>
                    <td>৳ <%= formatter.format(price) %></td>
                    <td><%= unit %></td>
                    <td>
                        <a href="#" class="action-btn view"><i class="fas fa-eye"></i></a>
                        <a href="#" class="action-btn edit"><i class="fas fa-pencil-alt"></i></a>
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