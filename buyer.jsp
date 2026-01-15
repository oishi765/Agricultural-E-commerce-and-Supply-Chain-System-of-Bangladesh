<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="your.package.name.Buyer" %>  <%-- আপনার Buyer ক্লাসের সঠিক পাথ দিন --%>
<%@ page import="your.package.name.Order" %>  <%-- আপনার Order ক্লাসের সঠিক পাথ দিন --%>
<%@ page import="your.package.name.Account" %> <%-- আপনার Account ক্লাসের সঠিক পাথ দিন --%>

<%
    // সেশন থেকে ডেটা আনা হচ্ছে
    Buyer buyer = (Buyer) session.getAttribute("buyerProfile");
    List<Order> orders = (List<Order>) session.getAttribute("buyerOrders");
    Account account = (Account) session.getAttribute("buyerAccount");

    // সংখ্যা ফরম্যাট করার জন্য
    DecimalFormat df = new DecimalFormat("#,##0.00");
    // তারিখ ফরম্যাট করার জন্য
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM, yyyy");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= (buyer != null) ? buyer.getFullName() + "'s Profile" : "Buyer Profile" %></title>
    
    <link rel="stylesheet" href="css/buyer_profile_styles.css">
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>

<div class="profile-page-container">
    <% if (buyer != null && orders != null && account != null) { %>
    <div class="profile-grid">

        <!-- বাম কলাম: প্রোফাইল কার্ড -->
        <aside class="profile-card">
            <div class="profile-avatar">
                <span><%= buyer.getFullName().substring(0, 1) %></span>
            </div>
            <h2 class="profile-name"><%= buyer.getFullName() %></h2>
            <p class="profile-username">@<%= buyer.getUsername() %></p>
            <div class="profile-stats">
                <div class="stat-item">
                    <h4>Total Orders</h4>
                    <p><%= orders.size() %></p>
                </div>
                <div class="stat-item">
                    <h4>Account Balance</h4>
                    <p><%= df.format(account.getBalance()) %> BDT</p>
                </div>
            </div>
            <a href="edit_profile.jsp" class="edit-profile-btn">Edit Profile</a>
        </aside>

        <!-- ডান কলাম: বিস্তারিত তথ্য ও অর্ডার হিস্ট্রি -->
        <main class="profile-main-content">
            <section class="info-section card">
                <h3>Personal Information</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <label>Full Name</label>
                        <span><%= buyer.getFullName() %></span>
                    </div>
                    <div class="info-item">
                        <label>Email Address</label>
                        <span><%= buyer.getEmail() %></span>
                    </div>
                    <div class="info-item">
                        <label>Phone Number</label>
                        <span><%= buyer.getPhone() %></span>
                    </div>
                    <div class="info-item">
                        <label>Address</label>
                        <span><%= buyer.getVillage() %>, <%= buyer.getCity() %></span>
                    </div>
                </div>
            </section>

            <section class="order-history-section card">
                <h3>Order History</h3>
                <div class="table-responsive">
                    <table class="order-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Date</th>
                                <th>Total Amount</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (orders.isEmpty()) { %>
                                <tr>
                                    <td colspan="5" class="no-orders">You have not placed any orders yet.</td>
                                </tr>
                            <% } else {
                                for (Order order : orders) {
                            %>
                                <tr>
                                    <td>#<%= order.getId() %></td>
                                    <td><%= sdf.format(order.getCreatedAt()) %></td>
                                    <td><%= df.format(order.getTotalAmount()) %> BDT</td>
                                    <td>
                                        <span class="status-badge status-<%= order.getStatus().toLowerCase() %>"><%= order.getStatus() %></span>
                                    </td>
                                    <td>
                                        <a href="order_details.jsp?orderId=<%= order.getId() %>" class="view-details-btn">View Details</a>
                                    </td>
                                </tr>
                            <%
                                } // for loop end
                            } // else end
                            %>
                        </tbody>
                    </table>
                </div>
            </section>
        </main>
    </div>
    <% } else { %>
        <p style="text-align: center; color: red;">Could not load buyer profile. Please log in again.</p>
    <% } %>
</div>

</body>
</html>