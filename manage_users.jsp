<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>

<div class="card">
    <div class="card-header">
        <h3>All Users</h3>
        <div>
            <input type="search" placeholder="Search users..." class="search-input"/>
            <button class="add-new-btn">+ Add New User</button>
        </div>
    </div>
    <div class="card-body full-width-table">
        <table>
            <thead>
                <tr>
                    <td>User ID</td>
                    <td>Full Name</td>
                    <td>Email</td>
                    <td>Phone</td>
                    <td>User Type</td>
                    <td>Joined On</td>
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
                        // *** আপনার পাসওয়ার্ডটি এখানে সঠিক আছে ***
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
                        
                        // UNION ALL ব্যবহার করে তিনটি টেবিল থেকে তথ্য একসাথে আনা হচ্ছে
                        // প্রতিটি ID-র সাথে একটি প্রিফিক্স যোগ করা হয়েছে
                        String sql = "SELECT CONCAT('B-', id) as unique_id, full_name, email, phone, created_at, 'Buyer' as user_type FROM buyer " +
                                     "UNION ALL " +
                                     "SELECT CONCAT('F-', id) as unique_id, full_name, email, phone, created_at, 'Farmer' as user_type FROM farmer " +
                                     "UNION ALL " +
                                     "SELECT CONCAT('S-', id) as unique_id, contact_name as full_name, email, phone, created_at, 'Supplier' as user_type FROM supplier " +
                                     "ORDER BY created_at DESC";
                        stmt = conn.createStatement();
                        rs = stmt.executeQuery(sql);
                        SimpleDateFormat sdf = new SimpleDateFormat("dd MMM, yyyy");

                        // টেবিলটি খালি থাকলে একটি মেসেজ দেখানোর জন্য ফ্ল্যাগ
                        boolean hasData = false;

                        while(rs.next()){
                            hasData = true; // ডেটা পাওয়া গেছে
                            String uniqueId = rs.getString("unique_id");
                            String name = rs.getString("full_name");
                            String email = rs.getString("email");
                            String phone = rs.getString("phone");
                            String userType = rs.getString("user_type");
                            String joinDate = sdf.format(rs.getTimestamp("created_at"));
                            
                            String typeClass = userType.toLowerCase();
                %>
                <tr>
                    <td><%= uniqueId %></td>
                    <td><%= name != null ? name : "N/A" %></td>
                    <td><%= email != null ? email : "N/A" %></td>
                    <td><%= phone != null ? phone : "N/A" %></td>
                    <td><span class="status-pill <%= typeClass %>"><%= userType %></span></td>
                    <td><%= joinDate %></td>
                    <td>
                        <a href="#" class="action-btn view"><i class="fas fa-eye"></i></a>
                        <a href="#" class="action-btn edit"><i class="fas fa-pencil-alt"></i></a>
                        <a href="#" class="action-btn delete"><i class="fas fa-trash"></i></a>
                    </td>
                </tr>
                <%
                        }
                        
                        // যদি কোনো ডেটা না পাওয়া যায়, তাহলে একটি মেসেজ দেখানো হবে
                        if (!hasData) {
                %>
                    <tr>
                        <td colspan="7" style="text-align: center; padding: 2rem;">No users found in the database.</td>
                    </tr>
                <%
                        }

                    } catch (Exception e) {
                        // এরর মেসেজটি পেজে দেখানোর জন্য
                        out.println("<tr><td colspan='7' style='color: red; text-align: center;'>An error occurred: " + e.getMessage() + "</td></tr>");
                        e.printStackTrace();
                    } finally {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (conn != null) conn.close();
                    }
                %>
            </tbody>
        </table>
        <%-- User Type এর জন্য অতিরিক্ত স্টাইল --%>
        <style>.status-pill.buyer{background-color:#007bff;} .status-pill.farmer{background-color:#28a745;} .status-pill.supplier{background-color:#6f42c1;}</style>
    </div>
</div>