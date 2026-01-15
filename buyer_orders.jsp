<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>
<%@ include file="dbconnect.jsp" %>

<%
  // session check
  Integer accountId = (Integer) session.getAttribute("account_id");
  String role = (String) session.getAttribute("role");
  Integer buyerId = (Integer) session.getAttribute("role_id");
  if (accountId == null || role == null || !"buyer".equalsIgnoreCase(role) || buyerId == null) {
    response.sendRedirect("login.jsp");
    return;
  }

  Connection c = (Connection) request.getAttribute("conn");
%>

<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>My Orders</title>
  <style>
    body{font-family: Arial, sans-serif; padding:20px;}
    table{border-collapse:collapse; width:100%;}
    th,td{padding:10px;border:1px solid #ddd;text-align:left;}
    th{background:#f7f7f7;}
    .btn{padding:8px 12px;background:#2C7A4B;color:#fff;border-radius:6px;text-decoration:none;}
  </style>
</head>
<body>
  <h2>My Orders</h2>

  <table>
    <thead>
      <tr>
        <th>Order ID</th>
        <th>Date</th>
        <th>Total</th>
        <th>Status</th>
        <th>Action</th>
      </tr>
    </thead>
    <tbody>
<%
  if (c == null) {
%>
      <tr><td colspan="5" style="color:red;">Database connection not available. Check dbconnect.jsp</td></tr>
<%
  } else {
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
      ps = c.prepareStatement("SELECT order_id, order_date, total_amount, status FROM orders WHERE buyer_id = ? ORDER BY order_date DESC");
      ps.setInt(1, buyerId);
      rs = ps.executeQuery();
      boolean any = false;
      SimpleDateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm");
      while (rs.next()) {
        any = true;
        int oid = rs.getInt("order_id");
        Timestamp dt = rs.getTimestamp("order_date");
        double total = rs.getDouble("total_amount");
        String status = rs.getString("status");
%>
      <tr>
        <td><%= oid %></td>
        <td><%= dt!=null ? df.format(dt) : "-" %></td>
        <td><%= String.format("%.2f", total) %></td>
        <td><%= status %></td>
        <td><a class="btn" href="order_details.jsp?order_id=<%=oid%>">View</a></td>
      </tr>
<%
      } // while
      if (!any) {
%>
      <tr><td colspan="5">You have no orders yet.</td></tr>
<%
      }
    } catch(Exception e) {
%>
      <tr><td colspan="5" style="color:red;">Error loading orders: <%= e.getMessage() %></td></tr>
<%
      e.printStackTrace();
    } finally {
      try{ if (rs!=null) rs.close(); }catch(Exception ignore){}
      try{ if (ps!=null) ps.close(); }catch(Exception ignore){}
    }
  } // connection null check
%>
    </tbody>
  </table>

  <p style="margin-top:18px;"><a href="buyer_dashboard.jsp">Back to Dashboard</a></p>
</body>
</html>

<%
  try { if (c != null && !c.isClosed()) c.close(); } catch(Exception ignore) {}
%>
