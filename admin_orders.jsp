<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%
  String role = (String) session.getAttribute("role");
  if (role == null || !"admin".equalsIgnoreCase(role)) { response.sendRedirect("login.jsp"); return; }

  Connection c = null;
  try { c = (Connection) request.getAttribute("conn"); } catch(Exception e){}
  if (c==null) try { c = (Connection) request.getAttribute("dbConn"); } catch(Exception e){}

%>
<!doctype html><html><head><meta charset="utf-8"><title>Admin - Orders</title>
<style>table{border-collapse:collapse;width:100%}th,td{border:1px solid #ddd;padding:8px;}th{background:#f2f7f2}</style>
</head><body>
  <h2>Orders</h2>
  <p><a href="admin_dashboard.jsp">← Back to dashboard</a></p>

  <%
    if (c == null) {
      out.println("<div style='color:red'>DB connection not available.</div>");
    } else {
      try {
        // list orders with buyer name and item count
        String q = "SELECT o.order_id, o.order_date, o.total_amount, o.status, o.buyer_id, " +
                   " (SELECT COUNT(*) FROM order_item oi WHERE oi.order_id = o.order_id) AS item_count " +
                   "FROM orders o ORDER BY o.order_date DESC";
        PreparedStatement ps = c.prepareStatement(q);
        ResultSet rs = ps.executeQuery();
        out.println("<table><tr><th>Order</th><th>Date</th><th>Buyer</th><th>Items</th><th>Total</th><th>Status</th><th>Action</th></tr>");
        while (rs.next()) {
          int oid = rs.getInt("order_id");
          Timestamp dt = rs.getTimestamp("order_date");
          String status = rs.getString("status");
          double total = rs.getDouble("total_amount");
          int buyerId = rs.getInt("buyer_id");
          int items = rs.getInt("item_count");

          // try to fetch buyer name, fallback to buyers/buyer table variants
          String buyerName = "Buyer #"+buyerId;
          try {
            PreparedStatement bps = c.prepareStatement("SELECT full_name FROM buyers WHERE id = ?");
            bps.setInt(1, buyerId);
            ResultSet br = bps.executeQuery();
            if (br.next()) buyerName = br.getString(1);
            br.close(); bps.close();
          } catch(Exception e) {
            try {
              PreparedStatement bps2 = c.prepareStatement("SELECT name FROM buyer WHERE buyer_id = ?");
              bps2.setInt(1, buyerId);
              ResultSet br2 = bps2.executeQuery();
              if (br2.next()) buyerName = br2.getString(1);
              br2.close(); bps2.close();
            } catch(Exception e2) { /* ignore */ }
          }

          out.println("<tr>");
          out.println("<td>#"+oid+"</td>");
          out.println("<td>"+dt+"</td>");
          out.println("<td>"+buyerName+"</td>");
          out.println("<td>"+items+"</td>");
          out.println("<td>"+String.format("%.2f", total)+"</td>");
          out.println("<td>"+status+"</td>");
          out.println("<td><a href='admin_order_view.jsp?order_id="+oid+"'>View</a> | <a href='admin_order_edit.jsp?order_id="+oid+"'>Edit</a></td>");
          out.println("</tr>");
        }
        out.println("</table>");
        rs.close(); ps.close();
      } catch(Exception ex) {
        out.println("<div style='color:red'>Query failed: " + ex.getMessage() + "</div>");
      }
    }
  %>
</body></html>
