<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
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
  String msg = "";
  if ("POST".equalsIgnoreCase(request.getMethod())) {
    String full_name = request.getParameter("full_name");
    String phone = request.getParameter("phone");
    String email = request.getParameter("email");
    String city = request.getParameter("city");
    String village = request.getParameter("village");

    try {
      PreparedStatement ps = c.prepareStatement(
        "UPDATE buyers SET full_name=?, phone=?, email=?, city=?, village_union=? WHERE id = ?"
      );
      ps.setString(1, full_name);
      ps.setString(2, phone);
      ps.setString(3, email);
      ps.setString(4, city);
      ps.setString(5, village);
      ps.setInt(6, buyerId);
      int updated = ps.executeUpdate();
      ps.close();
      if (updated>0) msg = "✅ Profile updated successfully.";
      else msg = "⚠️ No change made.";
    } catch(Exception e){
      msg = "❗ Update error: " + e.getMessage();
      e.printStackTrace();
    }
  }

  // load current data
  String fullName="", phone="", email="", city="", village="";
  try {
    PreparedStatement ps2 = c.prepareStatement("SELECT full_name, phone, email, city, village_union FROM buyers WHERE id = ?");
    ps2.setInt(1, buyerId);
    ResultSet rs = ps2.executeQuery();
    if (rs.next()) {
      fullName = rs.getString("full_name");
      phone = rs.getString("phone");
      email = rs.getString("email");
      city = rs.getString("city");
      village = rs.getString("village_union");
    }
    rs.close(); ps2.close();
  } catch(Exception e) { e.printStackTrace(); }
%>

<!doctype html>
<html>
<head><meta charset="utf-8"><title>Edit Profile</title></head>
<body>
  <h2>Edit Profile</h2>
  <div style="color:green;"><%= msg %></div>
  <form method="post">
    <label>Full name</label><br>
    <input name="full_name" value="<%= fullName %>" /><br>
    <label>Phone</label><br>
    <input name="phone" value="<%= phone %>" /><br>
    <label>Email</label><br>
    <input name="email" value="<%= email %>" /><br>
    <label>City</label><br>
    <input name="city" value="<%= city %>" /><br>
    <label>Village</label><br>
    <input name="village" value="<%= village %>" /><br><br>
    <button type="submit">Save</button>
  </form>

  <p><a href="buyer_dashboard.jsp">Back to Dashboard</a></p>
</body>
</html>

<%
  try { if (c != null && !c.isClosed()) c.close(); } catch(Exception ignore){}
%>
