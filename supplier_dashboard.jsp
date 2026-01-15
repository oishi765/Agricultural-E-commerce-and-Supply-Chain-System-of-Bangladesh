<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Supplier Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
    <link rel="stylesheet" href="css/supplier_style_gorgeous.css"> 
</head>
<body>
    <%
        Integer supplierId = (Integer) session.getAttribute("supplierId");
        if (supplierId == null) {
            supplierId = 2; // পরীক্ষার জন্য ডিফল্ট আইডি 2 (Sultana Traders)
        }

        String supplierName = "Supplier";
        int totalProducts = 0;
        int totalStock = 0;
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); 

            // Get Supplier Name
            pstmt = conn.prepareStatement("SELECT company_name FROM supplier WHERE id = ?");
            pstmt.setInt(1, supplierId);
            rs = pstmt.executeQuery();
            if(rs.next()) supplierName = rs.getString("company_name");
            rs.close();
            pstmt.close();

            // Get Total Products
            pstmt = conn.prepareStatement("SELECT COUNT(id) FROM product WHERE supplier_id = ?");
            pstmt.setInt(1, supplierId);
            rs = pstmt.executeQuery();
            if(rs.next()) totalProducts = rs.getInt(1);
            rs.close();
            pstmt.close();
            
            // Get Total Stock
            pstmt = conn.prepareStatement("SELECT COALESCE(SUM(i.quantity), 0) FROM inventory i JOIN product p ON i.product_id = p.id WHERE p.supplier_id = ?");
            pstmt.setInt(1, supplierId);
            rs = pstmt.executeQuery();
            if(rs.next()) totalStock = rs.getInt(1);
            rs.close();
            pstmt.close();

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if(rs != null) try {rs.close();} catch(SQLException e){}
            if(pstmt != null) try {pstmt.close();} catch(SQLException e){}
            // Connection is kept open for the table below
        }
    %>
    <header>
    <div class="header-content">
        <h1>Welcome, <%= supplierName %></h1>
        <p>Here's a gorgeous overview of your business.</p>
    </div>
    <div class="header-actions">
        <%-- নতুন লগআউট বাটন --%>
        <a href="supplier_logout.jsp" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </div>
</header>

        <div class="cards-container">
            <div class="card">
                <div class="icon-wrapper"><i class="fas fa-box-open"></i></div>
                <div><h3><%= totalProducts %></h3><span>Total Products</span></div>
            </div>
            <div class="card">
                <div class="icon-wrapper"><i class="fas fa-warehouse"></i></div>
                <div><h3><%= totalStock %></h3><span>Total Units in Stock</span></div>
            </div>
             <div class="card">
                <div class="icon-wrapper"><i class="fas fa-chart-line"></i></div>
                <div><h3>৳ 50,000</h3><span>Monthly Revenue</span></div>
            </div>
        </div>

        <div class="table-card">
            <div class="card-header">
                <h2>My Products</h2>
                <button>+ Add New Product</button>
            </div>
            <table>
            <thead><tr><th>Product Name</th><th>Category</th><th>Price</th><th>Stock Status</th><th>Actions</th></tr></thead>
            <tbody>
            <%
                try {
                    // Re-open connection if it was closed
                    if(conn == null || conn.isClosed()){
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
                    }
                
                    String sql = "SELECT p.id, p.name, c.name as category, p.price, COALESCE(SUM(i.quantity), 0) as stock " +
                                 "FROM product p " +
                                 "JOIN category c ON p.category_id = c.id " +
                                 "LEFT JOIN inventory i ON p.id = i.product_id " +
                                 "WHERE p.supplier_id = ? GROUP BY p.id ORDER BY p.name";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, supplierId);
                    rs = pstmt.executeQuery();
                    
                    if (!rs.isBeforeFirst()) {
                        out.println("<tr><td colspan='5' style='text-align:center; padding: 2rem;'>You have not added any products yet.</td></tr>");
                    }

                    while(rs.next()){
                        int stock = rs.getInt("stock");
                        String stockStatus, stockClass;
                        if(stock == 0) {
                            stockStatus = "Out of Stock";
                            stockClass = "out";
                        } else if (stock < 50) {
                            stockStatus = "Low Stock";
                            stockClass = "low";
                        } else {
                            stockStatus = "In Stock";
                            stockClass = "ok";
                        }
            %>
                <tr>
                    <td><strong><%= rs.getString("name") %></strong></td>
                    <td><%= rs.getString("category") %></td>
                    <td>৳ <%= new DecimalFormat("##,###.00").format(rs.getDouble("price")) %></td>
                    <td><span class="stock-status <%= stockClass %>"><%= stockStatus %> (<%= stock %>)</span></td>
                    <td>
                        <a href="#" class="action-btn edit" title="Edit"><i class="fas fa-pencil-alt"></i></a>
                        <a href="#" class="action-btn delete" title="Delete"><i class="fas fa-trash"></i></a>
                    </td>
                </tr>
            <%
                    }
                } catch(Exception e){ e.printStackTrace(); }
                finally {
                    if(rs!=null) try { rs.close(); } catch (SQLException e) {}
                    if(pstmt!=null) try { pstmt.close(); } catch (SQLException e) {}
                    if(conn!=null) try { conn.close(); } catch (SQLException e) {}
                }
            %>
            </tbody>
            </table>
        </div>
    </div>
</body>
</html>