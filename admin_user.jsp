<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%
  // session check
  String role = (String) session.getAttribute("role");
  if (role == null || !"admin".equalsIgnoreCase(role)) {
    response.sendRedirect("login.jsp");
    return;
  }

  // get connection (try different attribute names)
  Connection c = null;
  try { c = (Connection) request.getAttribute("conn"); } catch(Exception e){}
  if (c==null) try { c = (Connection) request.getAttribute("dbConn"); } catch(Exception e){}

  // helper to run queries and fallback table names if necessary
  String buyersTable = "buyers";
  String farmersTable = "farmers";
  String suppliersTable = "suppliers";
  String adminsTable = "admins";

  String msg = "";
%>
<!doctype html><html><head>
  <meta charset="utf-8"><title>Admin - Manage Users</title>
  <style>
    body{font-family: Arial;margin:20px;}
    table{border-collapse:collapse;width:100%;}
    th,td{border:1px solid #ddd;padding:8px;}
    th{background:#f2f7f2;}
    .btn{display:inline-block;padding:8px 12px;background:#2C7A4B;color:#fff;border-radius:6px;text-decoration:none;}
  </style>
</head><body>
  <h2>Manage Users</h2>
  <p><a href="admin_dashboard.jsp">← Back to dashboard</a></p>

  <%
    if (c == null) {
  %>
    <div style="color:red">Database connection not available. Make sure <code>dbconnect.jsp</code> sets the connection as request attribute "dbConn" or "conn".</div>
  <%
    } else {
      try {
        out.println("<h3>Buyers</h3>");
        PreparedStatement ps = c.prepareStatement("SELECT id, username, full_name, phone, email, city, village_union FROM " + buyersTable + " ORDER BY id");
        ResultSet rs = ps.executeQuery();
        out.println("<table><tr><th>ID</th><th>Username</th><th>Name</th><th>Phone</th><th>Email</th><th>City/Union</th><th>Action</th></tr>");
        while (rs.next()) {
          out.println("<tr>");
          out.println("<td>"+rs.getInt("id")+"</td>");
          out.println("<td>"+rs.getString("username")+"</td>");
          out.println("<td>"+rs.getString("full_name")+"</td>");
          out.println("<td>"+rs.getString("phone")+"</td>");
          out.println("<td>"+rs.getString("email")+"</td>");
          out.println("<td>"+rs.getString("city")+" / "+rs.getString("village_union")+"</td>");
          out.println("<td><a class='btn' href='admin_edit_user.jsp?type=buyer&id="+rs.getInt("id")+"'>Edit</a></td>");
          out.println("</tr>");
        }
        out.println("</table>");
        rs.close(); ps.close();
      } catch(Exception ex) {
        // fallback: maybe table name is 'buyer' or columns differ
        msg += "Buyers listing: " + ex.getMessage() + "<br>";
      }

      try {
        out.println("<h3>Farmers</h3>");
        PreparedStatement ps2 = c.prepareStatement("SELECT farmer_id AS id, name AS username, name AS full_name, phone, email, city, village AS village_union FROM farmer ORDER BY farmer_id");
        ResultSet rs2 = ps2.executeQuery();
        out.println("<table><tr><th>ID</th><th>Username</th><th>Name</th><th>Phone</th><th>Email</th><th>City/Union</th><th>Action</th></tr>");
        while (rs2.next()) {
          out.println("<tr>");
          out.println("<td>"+rs2.getInt("id")+"</td>");
          out.println("<td>"+rs2.getString("username")+"</td>");
          out.println("<td>"+rs2.getString("full_name")+"</td>");
          out.println("<td>"+rs2.getString("phone")+"</td>");
          out.println("<td>"+rs2.getString("email")+"</td>");
          out.println("<td>"+rs2.getString("city")+" / "+rs2.getString("village_union")+"</td>");
          out.println("<td><a class='btn' href='admin_edit_user.jsp?type=farmer&id="+rs2.getInt("id")+"'>Edit</a></td>");
          out.println("</tr>");
        }
        out.println("</table>");
        rs2.close(); ps2.close();
      } catch(Exception ex) {
        msg += "Farmers listing: " + ex.getMessage() + "<br>";
      }

      try {
        out.println("<h3>Suppliers</h3>");
        PreparedStatement ps3 = c.prepareStatement("SELECT supplier_id AS id, name AS username, contact_person AS full_name, phone, '' AS email, city, address AS village_union FROM supplier ORDER BY supplier_id");
        ResultSet rs3 = ps3.executeQuery();
        out.println("<table><tr><th>ID</th><th>Username</th><th>Name/Contact</th><th>Phone</th><th>Email</th><th>City/Address</th><th>Action</th></tr>");
        while (rs3.next()) {
          out.println("<tr>");
          out.println("<td>"+rs3.getInt("id")+"</td>");
          out.println("<td>"+rs3.getString("username")+"</td>");
          out.println("<td>"+rs3.getString("full_name")+"</td>");
          out.println("<td>"+rs3.getString("phone")+"</td>");
          out.println("<td>"+rs3.getString("email")+"</td>");
          out.println("<td>"+rs3.getString("city")+" / "+rs3.getString("village_union")+"</td>");
          out.println("<td><a class='btn' href='admin_edit_user.jsp?type=supplier&id="+rs3.getInt("id")+"'>Edit</a></td>");
          out.println("</tr>");
        }
        out.println("</table>");
        rs3.close(); ps3.close();
      } catch(Exception ex) {
        msg += "Suppliers listing: " + ex.getMessage() + "<br>";
      }

      try {
        out.println("<h3>Admins</h3>");
        PreparedStatement ps4 = c.prepareStatement("SELECT id, username, full_name, phone, email, city, village_union FROM admins ORDER BY id");
        ResultSet rs4 = ps4.executeQuery();
        out.println("<table><tr><th>ID</th><th>Username</th><th>Name</th><th>Phone</th><th>Email</th><th>City/Union</th><th>Action</th></tr>");
        while (rs4.next()) {
          out.println("<tr>");
          out.println("<td>"+rs4.getInt("id")+"</td>");
          out.println("<td>"+rs4.getString("username")+"</td>");
          out.println("<td>"+rs4.getString("full_name")+"</td>");
          out.println("<td>"+rs4.getString("phone")+"</td>");
          out.println("<td>"+rs4.getString("email")+"</td>");
          out.println("<td>"+rs4.getString("city")+" / "+rs4.getString("village_union")+"</td>");
          out.println("<td><a class='btn' href='admin_edit_user.jsp?type=admin&id="+rs4.getInt("id")+"'>Edit</a></td>");
          out.println("</tr>");
        }
        out.println("</table>");
        rs4.close(); ps4.close();
      } catch(Exception ex) {
        msg += "Admins listing: " + ex.getMessage() + "<br>";
      }

      if (!msg.isEmpty()) out.println("<div style='color:darkred;margin-top:12px;'>Some lists failed:<br>" + msg + "</div>");
    }
  %>

</body></html>
