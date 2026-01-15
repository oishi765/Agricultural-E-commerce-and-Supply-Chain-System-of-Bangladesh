<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="dbconnect.jsp" %>
<%@ include file="header.jsp" %>

<%!
  public String esc(String s){ if (s==null) return ""; return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#x27;"); }
%>

<%
  String q = request.getParameter("q");
  String cat = request.getParameter("category");
  StringBuilder sql = new StringBuilder("SELECT p.id, p.name, p.price, p.image, c.name AS category_name, p.category_id FROM product p LEFT JOIN category c ON p.category_id = c.id");
  List<Object> params = new ArrayList<>();
  boolean hasWhere = false;
  if (q != null && !q.trim().isEmpty()) { sql.append(" WHERE p.name LIKE ?"); params.add("%" + q.trim() + "%"); hasWhere = true; }
  if (cat != null && !cat.trim().isEmpty()) {
    try { int cid = Integer.parseInt(cat.trim()); sql.append(hasWhere ? " AND" : " WHERE").append(" p.category_id = ?"); params.add(cid); hasWhere = true; } catch(Exception e){}
  }
  sql.append(" ORDER BY p.name ASC");
  PreparedStatement ps = conn.prepareStatement(sql.toString());
  for (int i=0;i<params.size();i++) ps.setObject(i+1, params.get(i));
  ResultSet rs = ps.executeQuery();
%>

<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>All Crops</title>
  <link rel="stylesheet" href="css/productList.css">
</head>
<body class="page-wrap">
  <div class="container">
    <div class="products-header">
      <a href="cart.jsp" class="cart-link">View Cart</a>
      <h1 class="page-title">All Crops</h1>
    </div>

    <div class="search-row">
      <form action="product_list.jsp" method="get" style="display:flex;align-items:center;">
        <input type="search" name="q" placeholder="Search by crop name..." value="<%= esc(q) %>" />
        <input type="text" name="category" placeholder="Filter by Category ID" value="<%= esc(cat) %>" />
        <button class="btn-search" type="submit">Search</button>
      </form>
    </div>

    <div class="product-grid">
      <%
        boolean any = false;
        while (rs.next()) {
          any = true;
          int id = rs.getInt("id");
          String name = rs.getString("name");
          String image = rs.getString("image");
          double price = rs.getDouble("price");
          String cname = rs.getString("category_name");
          int cid = rs.getInt("category_id");
          if (image == null || image.trim().isEmpty()) image = "default_product.jpg";
      %>

      <article class="card">
        <a class="card-link" href="product_details.jsp?id=<%= id %>">
          <div class="card-media">
            <img src="images/<%= esc(image) %>" alt="<%= esc(name) %>">
          </div>

          <div class="card-body">
            <h3 class="card-title"><%= esc(name) %></h3>
            <p class="card-info"><a href="product_list.jsp?category=<%= cid %>" style="color:inherit;text-decoration:underline">Category: <%= esc(cname==null?"N/A":cname) %></a></p>
            <p class="card-price"><%= String.format("%.2f", price) %> BDT</p>
          </div>
        </a>

        <div class="card-actions">
          <a class="btn-details" href="product_details.jsp?id=<%= id %>">Details</a>
          <form class="add-form" action="add_to_cart.jsp" method="post" style="margin:0;">
            <input type="hidden" name="productId" value="<%= id %>">
            <input type="hidden" name="productName" value="<%= esc(name) %>">
            <input type="hidden" name="productPrice" value="<%= price %>">
            <input type="hidden" name="quantity" value="1">
            <button class="btn-add" type="submit">Add to Cart</button>
          </form>
        </div>
      </article>

      <% } // while %>

      <% if (!any) { %>
        <div style="grid-column:1/-1;padding:20px;text-align:center;color:#6c7b80;">No crops found.</div>
      <% } %>
    </div> <!-- product-grid -->

  </div> <!-- container -->
</body>
</html>

<%
  // close resources
  rs.close();
  ps.close();
  // do NOT close conn here if other includes expect it; but it's safe to close if each page includes dbconnect and no further DB needed.
  if (conn != null) try { conn.close(); } catch(Exception e) {}
%>
