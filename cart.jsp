<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%@ include file="header.jsp" %>
<%!
  public String esc(String s){ if(s==null) return ""; return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#x27;"); }
%>
<%
  Map<Integer, Map<String,Object>> cart = (Map<Integer, Map<String,Object>>) session.getAttribute("cart");
  if (cart == null) cart = new LinkedHashMap<>();
%>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Your Shopping Cart</title>
  <link rel="stylesheet" href="css/cart.css">
</head>
<body>
  <div class="cart-wrapper">
    <h1 class="cart-title">Your Shopping Cart</h1>

    <%
      if (cart.isEmpty()) {
    %>
      <div style="padding:20px;text-align:center;color:#6c7b80;">Your cart is empty. <a href="product_list.jsp">Continue shopping</a></div>
    <%
      } else {
        // build id list
        StringBuilder ids = new StringBuilder();
        for (Integer pid : cart.keySet()) { if (ids.length()>0) ids.append(","); ids.append(pid); }
        String q = "SELECT id, name, price, image FROM product WHERE id IN (" + ids.toString() + ")";
        PreparedStatement ps = conn.prepareStatement(q);
        ResultSet rs = ps.executeQuery();
        Map<Integer, Map<String,Object>> products = new LinkedHashMap<>();
        while (rs.next()) {
          Map<String,Object> p = new HashMap<>();
          p.put("name", rs.getString("name"));
          p.put("price", rs.getDouble("price"));
          p.put("image", rs.getString("image"));
          products.put(rs.getInt("id"), p);
        }
        rs.close();
        ps.close();

        double grandTotal = 0.0;
    %>

    <table class="cart-table">
      <thead>
        <tr><th>Product Name</th><th>Price</th><th>Quantity</th><th>Total</th><th>Action</th></tr>
      </thead>
      <tbody>
      <%
        for (Map.Entry<Integer, Map<String,Object>> en : cart.entrySet()) {
          int pid = en.getKey();
          Map<String,Object> item = en.getValue();
          Map<String,Object> prod = products.get(pid);
          if (prod == null) continue;
          String pname = (String) prod.get("name");
          double price = (double) prod.get("price");
          String pimg = (String) prod.get("image");
          int qty = (int) item.get("quantity");
          double total = price * qty;
          grandTotal += total;
      %>
        <tr>
          <td class="pname">
            <div class="pinfo">
              <div class="thumb"><img src="images/<%= esc(pimg==null?"default_product.jpg":pimg) %>" alt="<%= esc(pname) %>"></div>
              <div class="ptext"><%= esc(pname) %></div>
            </div>
          </td>
          <td class="price"><%= String.format("%.2f BDT", price) %></td>
          <td class="qty">
            <form class="qty-form" action="update_cart.jsp" method="post">
              <input type="hidden" name="productId" value="<%= pid %>">
              <button class="qty-btn" name="op" value="decrease" type="submit">−</button>
              <input type="text" name="quantity" value="<%= qty %>" class="qty-input" />
              <button class="qty-btn" name="op" value="increase" type="submit">+</button>
            </form>
          </td>
          <td class="total"><%= String.format("%.2f BDT", total) %></td>
          <td class="action">
            <form action="remove_cart.jsp" method="post">
              <input type="hidden" name="productId" value="<%= pid %>">
              <button class="remove-btn" type="submit">Remove</button>
            </form>
          </td>
        </tr>
      <% } %>
      </tbody>
    </table>

    <div class="cart-footer">
      <a href="product_list.jsp" class="continue">Continue Shopping</a>
      <div class="grand">Grand Total: <span><%= String.format("%.2f BDT", grandTotal) %></span></div>
      <a href="checkout.jsp" class="checkout">Proceed to Checkout</a>
    </div>

    <%
      } // end else cart not empty
      if (conn != null) try { conn.close(); } catch(Exception e){}
    %>

  </div>
</body>
</html>
