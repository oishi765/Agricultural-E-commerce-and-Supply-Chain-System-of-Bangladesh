<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>
<%@ include file="dbconnect.jsp" %>

<%
  Integer accountId = (Integer) session.getAttribute("account_id");
  String role = (String) session.getAttribute("role");
  Integer buyerId = (Integer) session.getAttribute("role_id");
  if (accountId == null || role == null || !"buyer".equalsIgnoreCase(role) || buyerId == null) {
    response.sendRedirect("login.jsp");
    return;
  }

  String orderIdParam = request.getParameter("order_id");
  if (orderIdParam == null) {
    out.println("Order id required.");
    return;
  }
  int orderId = Integer.parseInt(orderIdParam);

  Connection c = (Connection) request.getAttribute("conn");
  if (c == null) {
    out.println("<div style='color:red;'>Database connection not available.</div>");
    return;
  }

  // verify ownership and load order header
  String orderStatus = "";
  double orderTotal = 0.0;
  Timestamp orderDate = null;
  String shipCity = "", shipAddress = "";
  PreparedStatement hps = null; ResultSet hrs = null;
  try {
    hps = c.prepareStatement("SELECT order_id, buyer_id, order_date, total_amount, status, shipping_city, shipping_address FROM orders WHERE order_id = ? AND buyer_id = ?");
    hps.setInt(1, orderId);
    hps.setInt(2, buyerId);
    hrs = hps.executeQuery();
    if (!hrs.next()) {
      out.println("<div style='color:red;'>Order not found or you don't have permission to view it.</div>");
      return;
    }
    orderDate = hrs.getTimestamp("order_date");
    orderTotal = hrs.getDouble("total_amount");
    orderStatus = hrs.getString("status");
    shipCity = hrs.getString("shipping_city");
    shipAddress = hrs.getString("shipping_address");
  } catch(Exception e) {
    out.println("<div style='color:red;'>Error loading order: " + e.getMessage() + "</div>");
    e.printStackTrace(new java.io.PrintWriter(out));
    return;
  } finally {
    try{ if (hrs!=null) hrs.close(); }catch(Exception ignored){}
    try{ if (hps!=null) hps.close(); }catch(Exception ignored){}
  }
%>

<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Order Details</title>
  <style> body{font-family:Arial;padding:20px;} table{border-collapse:collapse;width:100%} th,td{padding:8px;border:1px solid #ddd;} th{background:#f7f7f7;} </style>
</head>
<body>
  <h2>Order #<%= orderId %></h2>
  <p>
    Date: <%= orderDate %> <br/>
    Status: <strong><%= orderStatus %></strong> <br/>
    Total: <strong><%= String.format("%.2f", orderTotal) %></strong>
  </p>
  <p>
    Shipping: <%= shipCity != null ? shipCity : "-" %> — <%= shipAddress != null ? shipAddress : "-" %>
  </p>

  <h3>Items</h3>
  <table>
    <thead><tr><th>Product</th><th>Qty</th><th>Unit price</th><th>Subtotal</th></tr></thead>
    <tbody>
<%
  PreparedStatement ips = null; ResultSet irs = null;
  try {
    // try to join product table to show product name if product table exists
    // If product table doesn't exist or product id is null, we'll show product_id instead.
    String joinQuery = "SELECT oi.order_item_id, oi.product_id, oi.quantity, oi.unit_price, " +
                       "IFNULL(p.title, NULL) AS product_title " +
                       "FROM order_item oi LEFT JOIN product p ON oi.product_id = p.id " +
                       "WHERE oi.order_id = ?";
    ips = c.prepareStatement(joinQuery);
    ips.setInt(1, orderId);
    irs = ips.executeQuery();
    boolean any = false;
    while (irs.next()) {
      any = true;
      String prodTitle = irs.getString("product_title");
      int pid = irs.getInt("product_id");
      double qty = irs.getDouble("quantity");
      double price = irs.getDouble("unit_price");
      double sub = qty * price;
%>
      <tr>
        <td><%= prodTitle != null ? prodTitle : ("Product ID: " + pid) %></td>
        <td><%= (qty % 1.0 == 0.0) ? String.valueOf((int)qty) : String.valueOf(qty) %></td>
        <td><%= String.format("%.2f", price) %></td>
        <td><%= String.format("%.2f", sub) %></td>
      </tr>
<%
    }
    if (!any) {
%>
      <tr><td colspan="4">No items found for this order.</td></tr>
<%
    }
  } catch(Exception e) {
%>
      <tr><td colspan="4" style="color:red;">Error loading items: <%= e.getMessage() %></td></tr>
<%
    e.printStackTrace(new java.io.PrintWriter(out));
  } finally {
    try{ if (irs!=null) irs.close(); }catch(Exception ignore){}
    try{ if (ips!=null) ips.close(); }catch(Exception ignore){}
  }
%>
    </tbody>
  </table>

  <p style="margin-top:16px;"><a href="buyer_orders.jsp">Back to Orders</a></p>
</body>
</html>

<%
  try { if (c != null && !c.isClosed()) c.close(); } catch(Exception ignore){}
%>
