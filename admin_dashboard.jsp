<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Oishi Agri Admin Dashboard</title>
    <link rel="stylesheet" href="css/admin_style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
</head>
<body>

    <%
        // URL থেকে বর্তমান পেজের নাম নেওয়া হচ্ছে, যাতে সাইডবারের active class ঠিকমতো কাজ করে
        String currentPage = request.getParameter("page");
        if (currentPage == null) {
            currentPage = "overview"; // যদি কোনো page প্যারামিটার না থাকে, তবে dashboard হলো ডিফল্ট পেজ
        }
    %>

    <div class="sidebar">
        <div class="sidebar-header">
            <h3><i class="fas fa-leaf"></i> Oishi Admin</h3>
        </div>
        
        <ul class="sidebar-menu">
            <li><a href="?page=overview" class="<%= "overview".equals(currentPage) ? "active" : "" %>"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
            <li><a href="?page=profile" class="<%= "profile".equals(currentPage) ? "active" : "" %>"><i class="fas fa-user-circle"></i> Admin Profile</a></li>
            <li><a href="?page=orders" class="<%= "orders".equals(currentPage) || "edit_order".equals(currentPage) ? "active" : "" %>"><i class="fas fa-shopping-cart"></i> Manage Orders</a></li>
            <li><a href="?page=products" class="<%= "products".equals(currentPage) || "add_product".equals(currentPage) ? "active" : "" %>"><i class="fas fa-box"></i> Manage Products</a></li>
            <li><a href="?page=categories" class="<%= "categories".equals(currentPage) ? "active" : "" %>"><i class="fas fa-tags"></i> Categories</a></li>
            <li><a href="?page=users" class="<%= "users".equals(currentPage) ? "active" : "" %>"><i class="fas fa-users"></i> User Management</a></li>
            <li><a href="?page=inventory" class="<%= "inventory".equals(currentPage) ? "active" : "" %>"><i class="fas fa-warehouse"></i> Inventory</a></li>
            <li><a href="?page=payments" class="<%= "payments".equals(currentPage) ? "active" : "" %>"><i class="fas fa-credit-card"></i> Payments</a></li>
            <li><a href="?page=reviews" class="<%= "reviews".equals(currentPage) ? "active" : "" %>"><i class="fas fa-star"></i> Reviews</a></li>
        </ul>
        <div class="sidebar-footer">
             <a href="logout.jsp" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </div>

    <div class="main-content">
        <header>
            <h2>
                Welcome, Evana Hossain Oishi!
            </h2>
            <div class="user-wrapper">
                <div>
                    <h4>Evana Hossain</h4>
                    <small>Super Admin</small>
                </div>
            </div>
        </header>

        <main>
            <%-- URL প্যারামিটার অনুযায়ী সঠিক পেজ এখানে লোড হবে --%>
            <%
                if ("overview".equals(currentPage)) {
            %>
                <jsp:include page="dashboard_overview.jsp" />
            <%
                } else if ("profile".equals(currentPage)) {
            %>
                 <jsp:include page="admin_profile.jsp" />
            <%
                } else if ("orders".equals(currentPage)) {
            %>
                 <jsp:include page="manage_orders.jsp" />
            <%
                } else if ("edit_order".equals(currentPage)) {
            %>
                 <jsp:include page="edit_order.jsp" />
            <%
                } else if ("products".equals(currentPage)) {
            %>
                 <jsp:include page="manage_products.jsp" />
            <%
                } else if ("add_product".equals(currentPage)) {
            %>
                 <jsp:include page="add_product.jsp" />
            <%
                } else if ("categories".equals(currentPage)) {
            %>
                 <jsp:include page="manage_categories.jsp" />
            <%
                } else if ("users".equals(currentPage)) { // *** নতুন এই ব্লকটি যোগ করা হয়েছে ***
            %>
                 <jsp:include page="manage_users.jsp" />
            <%
                } else if ("inventory".equals(currentPage)) { // *** নতুন এই ব্লকটি যোগ করা হয়েছে ***
            %>
                 <jsp:include page="manage_inventory.jsp" />
            <%
                } else if ("payments".equals(currentPage)) { // *** নতুন এই ব্লকটি যোগ করা হয়েছে ***
            %>
                 <jsp:include page="manage_payments.jsp" />
            <%
                } else if ("reviews".equals(currentPage)) { // *** নতুন এই ব্লকটি যোগ করা হয়েছে ***
            %>
                 <jsp:include page="manage_reviews.jsp" />
            <%
                } 
            %>
        </main>
    </div>

</body>
</html>