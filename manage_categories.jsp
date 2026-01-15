<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // Edit মোডের জন্য ভ্যারিয়েবল ডিক্লেয়ার করা হচ্ছে
    boolean isEditMode = false;
    int editId = 0;
    String editName = "";
    String editDescription = "";

    String action = request.getParameter("action");
    String idStr = request.getParameter("id");

    // যদি URL-এ action=edit থাকে, তাহলে ডাটাবেস থেকে সেই ক্যাটাগরির তথ্য আনা হবে
    if ("edit".equals(action) && idStr != null) {
        isEditMode = true;
        editId = Integer.parseInt(idStr);
        
        Connection editConn = null;
        PreparedStatement editPstmt = null;
        ResultSet editRs = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            editConn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "your_password"); // *** পাসওয়ার্ড দিন ***
            
            String sql = "SELECT name, description FROM category WHERE id = ?";
            editPstmt = editConn.prepareStatement(sql);
            editPstmt.setInt(1, editId);
            editRs = editPstmt.executeQuery();

            if (editRs.next()) {
                editName = editRs.getString("name");
                editDescription = editRs.getString("description");
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if(editRs != null) editRs.close();
            if(editPstmt != null) editPstmt.close();
            if(editConn != null) editConn.close();
        }
    }
%>

<div style="display: grid; grid-template-columns: 2fr 1fr; gap: 2rem;">
    <%-- বাম পাশের টেবিল --%>
    <div class="card">
        <div class="card-header">
            <h3>All Categories</h3>
        </div>
        <div class="card-body full-width-table">
            <table>
                <thead>
                    <tr>
                        <td>Category ID</td>
                        <td>Category Name</td>
                        <td>Description</td>
                        <td>Actions</td>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection connCat = null;
                        Statement stmtCat = null;
                        ResultSet rsCat = null;
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            connCat = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123"); //*** পাসওয়ার্ড দিন ***
                            
                            String sqlCat = "SELECT id, name, description FROM category ORDER BY id DESC";
                            stmtCat = connCat.createStatement();
                            rsCat = stmtCat.executeQuery(sqlCat);

                            while(rsCat.next()){
                                int catId = rsCat.getInt("id");
                                String catName = rsCat.getString("name");
                                String catDesc = rsCat.getString("description");
                    %>
                    <tr>
                        <td><%= catId %></td>
                        <td><%= catName %></td>
                        <td><%= (catDesc != null) ? catDesc : "" %></td>
                        <td>
                            <%-- Edit বাটনটি এখন এই পেজকেই আবার কল করবে --%>
                            <a href="admin_dashboard.jsp?page=categories&action=edit&id=<%= catId %>" class="action-btn edit"><i class="fas fa-pencil-alt"></i></a>
                            
                            <%-- Delete বাটনটি process_category.jsp পেজকে কল করবে --%>
                            <a href="process_category.jsp?action=delete&id=<%= catId %>" class="action-btn delete" onclick="return confirm('Are you sure you want to delete this category? Products in this category might be affected.');"><i class="fas fa-trash"></i></a>
                        </td>
                    </tr>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            if (rsCat != null) rsCat.close();
                            if (stmtCat != null) stmtCat.close();
                            if (connCat != null) connCat.close();
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <%-- ডান পাশের 'Add New' বা 'Update' ফর্ম --%>
    <div class="card">
        <div class="card-header">
            <h3><%= isEditMode ? "Edit Category" : "Add New Category" %></h3>
        </div>
        <div class="card-body">
            <%-- ফর্মটি isEditMode এর উপর ভিত্তি করে action পরিবর্তন করবে --%>
            <form action="process_category.jsp?action=<%= isEditMode ? "update" : "add" %>" method="POST">
                
                <%-- Edit করার সময় ক্যাটাগরি আইডি পাঠানোর জন্য hidden input --%>
                <% if (isEditMode) { %>
                    <input type="hidden" name="id" value="<%= editId %>">
                <% } %>
                
                 <div style="margin-bottom: 1rem;">
                    <label>Category Name:</label>
                    <input type="text" name="name" class="search-input" style="width: 100%;" value="<%= editName %>" required>
                </div>
                <div style="margin-bottom: 1.5rem;">
                    <label>Description (optional):</label>
                    <textarea name="description" rows="4" class="search-input" style="width: 100%;"><%= editDescription %></textarea>
                </div>
                
                <button type="submit" class="add-new-btn" style="width: 100%;"><%= isEditMode ? "Update Category" : "Save Category" %></button>
                
                <%-- Edit মোডে থাকলে একটি Cancel বাটন দেখানো হবে --%>
                <% if (isEditMode) { %>
                    <a href="admin_dashboard.jsp?page=categories" style="display: block; text-align: center; margin-top: 1rem;">Cancel</a>
                <% } %>
            </form>
        </div>
    </div>
</div>