<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.DecimalFormat" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gorgeous Warehouse Dashboard</title>
    <!-- CSS and Fonts -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/warehouse_style.css">
</head>
<body>
    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        int totalWarehouses = 0;
        int totalCapacity = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); // আপনার পাসওয়ার্ড দিন
            stmt = conn.createStatement();
            
            // মোট ওয়্যারহাউস এবং মোট ধারণক্ষমতা গণনা
            ResultSet summaryRs = stmt.executeQuery("SELECT COUNT(id) as warehouse_count, SUM(capacity) as total_capacity FROM warehouse");
            if(summaryRs.next()){
                totalWarehouses = summaryRs.getInt("warehouse_count");
                totalCapacity = summaryRs.getInt("total_capacity");
            }
            summaryRs.close();

            // সমস্ত ওয়্যারহাউসের ডেটা আনা
            String sql = "SELECT name, location, capacity, manager FROM warehouse ORDER BY name";
            rs = stmt.executeQuery(sql);

        } catch (Exception e) {
            e.printStackTrace();
        }
    %>

    <div class="main-container">
        <!-- Header -->
        <header>
            <div class="header-title">
                <i class="fas fa-warehouse"></i>
                <h1>Warehouse Dashboard</h1>
            </div>
            <p class="header-subtitle">Real-time overview of your storage network.</p>
        </header>

        <!-- Summary Cards -->
        <div class="summary-cards">
            <div class="card card-1">
                 <div class="card-info">
                    <p>Total Warehouses</p>
                    <h2><%= totalWarehouses %></h2>
                </div>
                <div class="card-icon">
                    <i class="fas fa-industry"></i>
                </div>
            </div>
            <div class="card card-2">
                 <div class="card-info">
                    <p>Total Capacity (Units)</p>
                     <h2><%= new DecimalFormat("#,##,###").format(totalCapacity) %></h2>
                </div>
                <div class="card-icon">
                    <i class="fas fa-boxes-stacked"></i>
                </div>
            </div>
             <div class="card card-3">
                 <div class="card-info">
                    <p>Average Utilization (Demo)</p>
                    <h2>85%</h2>
                </div>
                 <div class="card-icon">
                    <i class="fas fa-chart-pie"></i>
                </div>
            </div>
        </div>

        <!-- Warehouse List Table -->
        <div class="data-table-container">
            <div class="table-header">
                <h3>Warehouse Network Details</h3>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Warehouse Name</th>
                            <th>Location</th>
                            <th>Capacity (Units)</th>
                            <th>Manager</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if(rs != null) {
                                while(rs.next()){
                        %>
                                    <tr>
                                        <td><i class="fas fa-building cell-icon"></i><%= rs.getString("name") %></td>
                                        <td><i class="fas fa-map-marker-alt cell-icon"></i><%= rs.getString("location") %></td>
                                        <td><%= new DecimalFormat("#,##,###").format(rs.getInt("capacity")) %></td>
                                        <td><i class="fas fa-user-tie cell-icon"></i><%= rs.getString("manager") %></td>
                                    </tr>
                        <%
                                }
                            } else {
                        %>
                            <tr>
                                <td colspan="4">No data available to display.</td>
                            </tr>
                        <%
                            }
                            try {
                                if(rs != null) rs.close();
                                if(stmt != null) stmt.close();
                                if(conn != null) conn.close();
                            } catch (SQLException ex) {
                                ex.printStackTrace();
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>