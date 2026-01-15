<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Products - Farmer Dashboard</title>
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
        <% String currentPage = "products"; %>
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
        <header>
            <h1><i class="fas fa-box-open"></i> Available Products</h1>
        </header>
        
        <div class="detail-box full-width">
             <div class="box-header">
                <h3>Product List in Market</h3>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Product Name</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Unit</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        Connection conn = null;
                        PreparedStatement pstmt = null;
                        ResultSet rs = null;
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
                            String sql = "SELECT p.name, c.name as category, p.price, p.unit FROM product p JOIN category c ON p.category_id = c.id ORDER BY p.name";
                            pstmt = conn.prepareStatement(sql);
                            rs = pstmt.executeQuery();
                            while(rs.next()){
                    %>
                        <tr>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("category") %></td>
                            <td>৳<%= new DecimalFormat("#,##,###.00").format(rs.getDouble("price")) %></td>
                            <td><%= rs.getString("unit") %></td>
                        </tr>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            if(rs!=null) rs.close();
                            if(pstmt!=null) pstmt.close();
                            if(conn!=null) conn.close();
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>