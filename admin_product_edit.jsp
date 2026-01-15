<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%
  String role = (String) session.getAttribute("role");
  if (role == null || !"admin".equalsIgnoreCase(role)) { response.sendRedirect("login.jsp"); return; }

  Connection c = null;
  try { c = (Connection) request.getAttribute("conn"); } catch(Exception e){}
  if (c == null) try { c = (Connection) request.getAttribute("dbConn"); } catch(Exception e){}

  String message = "";
  String idParam = request.getParameter("id");
  Integer id = (idParam==null? null: Integer.valueOf(idParam));
  String title = "";
  String description = "";
  String priceStr = "";
  String stock = "";

  if ("POST".equalsIgnoreCase(request.getMethod())) {
    title = request.getParameter("title");
    description = request.getParameter("description");
    priceStr = request.getParameter("price");
    stock = request.getParameter("stock");
    try {
      if (id == null) {
        PreparedStatement ins = c.prepareStatement("INSERT INTO product (title, description, price, stock, created_at) VALUES (?, ?, ?, ?, NOW())", Statement.RETURN_GENERATED_KEYS);
        ins.setString(1, title); ins.setString(2, description);
        ins.setBigDecimal(3, new java.math.BigDecimal(priceStr));
        ins.setString(4, stock);
        ins.executeUpdate();
        ins.close();
        message = "Product created.";
      } else {
        PreparedStatement up = c.prepareStatement("UPDATE product SET title=?, description=?, price=?, stock=? WHERE product_id = ?");
        up.setString(1, title); up.setString(2, description);
        up.setBigDecimal(3, new java.math.BigDecimal(priceStr));
        up.setString(4, stock);
        up.setInt(5, id);
        up.executeUpdate(); up.close();
        message = "Product updated.";
      }
    } catch(Exception ex) {
      message = "Error: " + ex.getMessage();
    }
  } else {
    if (id != null && c != null) {
      try {
        PreparedStatement ps = c.prepareStatement("SELECT title, description, price, stock FROM product WHERE product_id = ?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
          title = rs.getString("title");
          description = rs.getString("description");
          java.math.BigDecimal p = rs.getBigDecimal("price");
          priceStr = (p==null?"0.00": p.toString());
          stock = rs.getString("stock");
        }
        rs.close(); ps.close();
      } catch(Exception ignore){}
    }
  }
%>
<!doctype html><html><head><meta charset="utf-8"><title>Product edit</title></head><body>
  <h2><%= (id==null ? "New Product" : "Edit Product #"+id) %></h2>
  <p><a href="admin_products.jsp">← Back to products</a></p>

  <form method="post">
    <div><label>Title<br><input type="text" name="title" value="<%= title %>" style="width:400px"></label></div>
    <div><label>Price<br><input type="text" name="price" value="<%= priceStr %>" style="width:120px"></label></div>
    <div><label>Stock<br><input type="text" name="stock" value="<%= stock %>" style="width:120px"></label></div>
    <div><label>Description<br><textarea name="description" rows="6" cols="60"><%= description %></textarea></label></div>
    <div style="margin-top:8px"><button type="submit">Save</button></div>
  </form>

  <div style="margin-top:12px;color:green"><%= message %></div>
</body></html>
