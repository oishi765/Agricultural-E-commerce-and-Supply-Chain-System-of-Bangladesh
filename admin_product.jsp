<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%
  // only admin allowed
  String role = (String) session.getAttribute("role");
  if (role == null || !"admin".equalsIgnoreCase(role)) {
    response.sendRedirect("login.jsp");
    return;
  }

  // try connection attribute names used in your project
  Connection c = null;
  try { c = (Connection) request.getAttribute("conn"); } catch(Exception e){}
  if (c == null) try { c = (Connection) request.getAttribute("dbConn"); } catch(Exception e){}

%>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Admin — Manage Products</title>
  <style>
    body{font-family:Arial;padding:18px;}
    .btn{display:inline-block;padding:8px 12px;background:#2C7A4B;color:#fff;border-radius:6px;text-decoration:none}
    table{width:100%;border-collapse:collapse;margin-top:12px}
    th,td{padding:10px;border:1px solid #ddd}
    th{background:#f2f7f2}
  </style>
</head>
<body>
  <h2>Manage Products</h2>
  <p><a href="admin_dashboard.jsp">← Back to dashboard</a> &nbsp; <a class="btn" href="admin_product_edit.jsp">+ New Product</a></p>

  <%
    if (c == null) {
      out.println("<div style='color:red'>Database connection not available. Ensure dbconnect.jsp sets request attribute 'conn' or 'dbConn'.</div>");
    } else {
      try {
        // Pick the most common table/column names. If your table/columns differ adjust below.
        String q = "SELECT product_id, title, price, stock, created_at FROM product ORDER BY created_at DESC";
        PreparedStatement ps = c.prepareStatement(q);
        ResultSet rs = ps.executeQuery();

        out.println("<table>");
        out.println("<tr><th>ID</th><th>Title</th><th>Price</th><th>Stock</th><th>Created</th><th>Action</th></tr>");

        boolean any = false;
        while (rs.next()) {
          any = true;
          int id = rs.getInt("product_id");
          String title = rs.getString("title");
          double price = rs.getDouble("price");
          String stock = rs.getString("stock");
          Timestamp created = rs.getTimestamp("created_at");
          out.println("<tr>");
          out.println("<td>"+id+"</td>");
          out.println("<td>"+title+"</td>");
          out.println("<td>"+String.format("%.2f", price)+"</td>");
          out.println("<td>"+(stock==null?"-":stock)+"</td>");
          out.println("<td>"+created+"</td>");
          out.println("<td><a href='admin_product_edit.jsp?id="+id+"'>Edit</a> | <a href='admin_product_delete.jsp?id="+id+"' onclick=\"return confirm('Delete product #"+id+"?')\">Delete</a></td>");
          out.println("</tr>");
        }
        if (!any) out.println("<tr><td colspan='6' style='text-align:center;padding:18px'>No products found.</td></tr>");
        out.println("</table>");

        rs.close(); ps.close();
      } catch(Exception ex) {
        out.println("<div style='color:red;margin-top:12px'>Query failed: " + ex.getMessage() + "</div>");
      }
    }
  %>
</body>
</html>
