<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String orderIdStr = request.getParameter("id");
    String currentStatus = "";
    int orderId = 0;

    if (orderIdStr != null) {
        orderId = Integer.parseInt(orderIdStr);
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); // *** পাসওয়ার্ড দিন ***
            String sql = "SELECT status FROM orders WHERE id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, orderId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                currentStatus = rs.getString("status");
            }
            conn.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
%>

<div class="card">
    <div class="card-header">
        <h3>Edit Order Status (Order ID: <%= orderId %>)</h3>
    </div>
    <div class="card-body">
        <form action="update_order.jsp" method="POST" style="max-width: 500px; margin: auto;">
            <input type="hidden" name="orderId" value="<%= orderId %>">
            
            <div style="margin-bottom: 1.5rem;">
                <label for="status" style="display: block; margin-bottom: 0.5rem; font-weight: 600;">Order Status:</label>
                <select name="status" id="status" class="search-input" style="width: 100%;">
                    <% String[] statuses = {"pending", "confirmed", "shipped", "delivered", "cancelled"}; %>
                    <% for (String s : statuses) { %>
                        <option value="<%= s %>" <%= s.equalsIgnoreCase(currentStatus) ? "selected" : "" %>><%= s %></option>
                    <% } %>
                </select>
            </div>
            
            <button type="submit" class="add-new-btn" style="width: 100%;">Update Status</button>
        </form>
    </div>
</div>