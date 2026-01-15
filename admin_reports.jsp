<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%
  String role = (String) session.getAttribute("role");
  if (role == null || !"admin".equalsIgnoreCase(role)) { response.sendRedirect("login.jsp"); return; }
  Connection c = (Connection) request.getAttribute("dbConn");
  if (c==null) c = (Connection) request.getAttribute("conn");
%>
<!doctype html><html><head><meta charset="utf-8"><title>Admin - Reports</title></head><body>
  <h2>Reports & Summary</h2>
  <p><a href="admin_dashboard.jsp">← Back to dashboard</a></p>
  <%
    if (c == null) { out.println("<div style='color:red'>DB connect missing</div>"); }
    else {
      try {
        // total counts
        Statement s = c.createStatement();
        ResultSet r1 = s.executeQuery("SELECT COUNT(*) FROM account");
        r1.next(); int totalAccounts = r1.getInt(1); r1.close();

        ResultSet r2 = s.executeQuery("SELECT COUNT(*) FROM buyers");
        int buyers = 0; if (r2.next()) buyers = r2.getInt(1); r2.close();

        ResultSet r3 = s.executeQuery("SELECT COUNT(*) FROM suppliers");
        int suppliers = 0; if (r3.next()) suppliers = r3.getInt(1); r3.close();

        ResultSet r4 = s.executeQuery("SELECT COUNT(*) FROM farmer");
        int farmers = 0; if (r4.next()) farmers = r4.getInt(1); r4.close();

        ResultSet r5 = s.executeQuery("SELECT COUNT(*) FROM orders");
        int orders = 0; if (r5.next()) orders = r5.getInt(1); r5.close();

        ResultSet r6 = s.executeQuery("SELECT IFNULL(SUM(total_amount),0) FROM orders");
        double sales = 0; if (r6.next()) sales = r6.getDouble(1); r6.close();

        out.println("<ul>");
        out.println("<li>Total accounts: "+totalAccounts+"</li>");
        out.println("<li>Buyers: "+buyers+"</li>");
        out.println("<li>Suppliers: "+suppliers+"</li>");
        out.println("<li>Farmers: "+farmers+"</li>");
        out.println("<li>Total orders: "+orders+"</li>");
        out.println("<li>Total sales: "+String.format("%.2f", sales)+"</li>");
        out.println("</ul>");
        s.close();
      } catch(Exception ex) { out.println("<div style='color:red'>Report error: "+ex.getMessage()+"</div>"); }
    }
  %>
</body></html>
