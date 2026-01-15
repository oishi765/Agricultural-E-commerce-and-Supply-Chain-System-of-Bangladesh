<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="dbconnect.jsp" %>
<%@ include file="header.jsp" %>
<%!
  // Safe escape
  public String esc(String s){
    if (s == null) return "";
    return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;")
            .replace("\"","&quot;").replace("'","&#x27;");
  }
%>
<%
  // validate id param
  String idStr = request.getParameter("id");
  if (idStr == null || idStr.trim().isEmpty()) {
      response.sendRedirect("product_list.jsp");
      return;
  }
  int id = 0;
  try { id = Integer.parseInt(idStr); } catch(Exception e){ response.sendRedirect("product_list.jsp"); return; }

  // variables for view
  String name = "Product Not Found";
  String description = "";
  String origin = "";
  String supplierName = "";
  String imageName = "default_product.jpg";
  String unit = "kg";
  double price = 0.0;

  // DB objects
  Connection localConn = conn; // provided by dbconnect.jsp
  PreparedStatement ps = null;
  ResultSet rs = null;

  try {
      // select main product fields + product_details (if present) and supplier_id (if exists)
      // We only LEFT JOIN product_details (expected present). Supplier lookup will be separate (safer).
      String sql = "SELECT p.id, p.name, p.price, p.unit, p.image, p.supplier_id, pd.description, pd.origin " +
                   "FROM product p LEFT JOIN product_details pd ON p.id = pd.product_id " +
                   "WHERE p.id = ?";
      ps = localConn.prepareStatement(sql);
      ps.setInt(1, id);
      rs = ps.executeQuery();

      if (rs.next()) {
          name = rs.getString("name");
          price = rs.getDouble("price");
          String tmpUnit = rs.getString("unit");
          unit = (tmpUnit == null || tmpUnit.trim().isEmpty()) ? "kg" : tmpUnit;
          String tmpImg = rs.getString("image");
          imageName = (tmpImg == null || tmpImg.trim().isEmpty()) ? "default_product.jpg" : tmpImg;
          description = rs.getString("description");
          origin = rs.getString("origin");

          // try to get supplier name via supplier_id if present
          Object supObj = null;
          try {
              supObj = rs.getObject("supplier_id");
          } catch(Exception e) {
              supObj = null;
          }
          if (supObj != null) {
              try {
                  int supplierId = Integer.parseInt(String.valueOf(supObj));
                  // try separate query for supplier (in try/catch: supplier table might not exist)
                  PreparedStatement sps = null;
                  ResultSet srs = null;
                  try {
                      sps = localConn.prepareStatement("SELECT contact_name FROM supplier WHERE id = ?");
                      sps.setInt(1, supplierId);
                      srs = sps.executeQuery();
                      if (srs.next()) {
                          supplierName = srs.getString("contact_name");
                      }
                  } catch(Exception se) {
                      // supplier table might not exist or query failed; ignore
                      supplierName = "";
                  } finally {
                      if (srs != null) try { srs.close(); } catch(SQLException ignore) {}
                      if (sps != null) try { sps.close(); } catch(SQLException ignore) {}
                  }
              } catch(Exception ex) {
                  // parsing supplier id failed -> ignore
              }
          }
      } else {
          out.println("<div style='padding:40px'>Product not found. <a href='product_list.jsp'>Back</a></div>");
          return;
      }
  } catch(Exception ex) {
      // show a friendly error but continue (so UI still renders without crashing)
      out.println("<div style='color:red;padding:12px'>Error loading product: " + esc(ex.getMessage()) + "</div>");
  } finally {
      if (rs != null) try { rs.close(); } catch(SQLException ignore) {}
      if (ps != null) try { ps.close(); } catch(SQLException ignore) {}
      // do not close localConn here if other includes expect it; but if dbconnect created a fresh connection for this page it's okay
      if (localConn != null) {
          try {
              // check if connection should be closed: if dbconnect.jsp created it and set as page-scope variable,
              // closing it here is acceptable. If you use connection pooling, remove this close.
              localConn.close();
          } catch(Exception ignore) {}
      }
  }
%>

<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title><%= esc(name) %> - Details</title>
  <link rel="stylesheet" href="css/productDetails.css">
  <style>
    /* small fallback style if CSS missing */
    .product-details-container { max-width:1100px; margin:36px auto; background:#fff; padding:30px; border-radius:10px; box-shadow:0 8px 26px rgba(0,0,0,.06); display:flex; gap:36px; }
    .product-image-section img{ width:100%; max-width:480px; border-radius:8px; object-fit:cover; }
    .product-info-section h1{ font-size:34px; margin:0 0 10px; color:#1f3b3a; }
    .section h2{ margin:14px 0 8px; color:#0f6f5b; border-bottom:2px solid #0ea46f22; padding-bottom:6px; display:inline-block; }
    .price-section{ margin:18px 0; font-size:26px; color:#0ea46f; font-weight:800; }
  </style>
</head>
<body>
  <div class="product-details-container">
    <div class="product-image-section">
      <img src="images/<%= esc(imageName) %>" alt="<%= esc(name) %>">
    </div>

    <div class="product-info-section">
      <h1><%= esc(name) %></h1>
      <p><strong>Origin:</strong> <%= esc(origin) %></p>
      <p><strong>Supplier / Farmer:</strong> <%= esc(supplierName) %> </p>

      <div class="section">
        <h2>Description</h2>
        <p><%= esc(description) %></p>
      </div>

      <div class="section">
        <h2>Usage Instructions</h2>
        <p>Rinse before cooking. Use 2 cups of water for every 1 cup of rice.</p>
      </div>

      <div class="section">
        <h2>Nutritional Info</h2>
        <p>Per 100g: ~130 kcal, 28g Carbs, 2.7g Protein</p>
      </div>

      <div class="price-section">Price: <span><%= String.format("%.2f", price) %> BDT / <%= esc(unit) %></span></div>

      <form action="add_to_cart.jsp" method="post">
        <input type="hidden" name="productId" value="<%= id %>">
        <input type="hidden" name="productName" value="<%= esc(name) %>">
        <input type="hidden" name="productPrice" value="<%= price %>">
        <input type="number" name="quantity" value="1" min="1" style="width:80px;padding:8px;border:1px solid #ddd;border-radius:6px;">
        <button type="submit" style="background:#ff6f2e;color:#fff;padding:10px 14px;border-radius:10px;border:0;margin-left:12px;cursor:pointer;">Add to Cart</button>
      </form>

    </div>
  </div>
</body>
</html>
