<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%
    String role = (String) session.getAttribute("role");
    if(role==null || !role.equals("admin")){ response.sendRedirect("login.jsp"); return; }
    Connection conn = (Connection) request.getAttribute("conn");

    // totals
    Statement st = conn.createStatement();
    ResultSet r1 = st.executeQuery("SELECT COUNT(*) AS cnt FROM orders");
    r1.next(); int totalOrders = r1.getInt("cnt"); r1.close();

    ResultSet r2 = st.executeQuery("SELECT IFNULL(SUM(total_amount),0) AS rev FROM orders WHERE DATE(order_date)=CURDATE()");
    r2.next(); java.math.BigDecimal todayRevenue = r2.getBigDecimal("rev"); r2.close();

    ResultSet r3 = st.executeQuery("SELECT COUNT(*) AS cnt FROM product WHERE stock <= 5");
    r3.next(); int lowStock = r3.getInt("cnt"); r3.close();
    st.close();
%>
<div class="container">
  <h2>Admin Dashboard</h2>
  <div class="grid">
    <div class="card"><h3>Total Orders</h3><p><%= totalOrders %></p></div>
    <div class="card"><h3>Today's Revenue</h3><p>? <%= todayRevenue %></p></div>
    <div class="card"><h3>Low Stock Items (<=5)</h3><p><%= lowStock %></p></div>
  </div>
</div>
