<%@ page import="java.sql.*" %>
<%@ include file="dbconnect.jsp" %>
<%
Object accObj = session.getAttribute("account_id");
if (accObj == null) {
    response.sendRedirect("login.jsp");
    return;
}
int accId = 0;
try {
    if (accObj instanceof Integer) accId = (Integer) accObj;
    else accId = Integer.parseInt(accObj.toString());
} catch(Exception e) {
    response.sendRedirect("login.jsp");
    return;
}


try {
    // NOTE: dbconnect.jsp sets request attribute name "conn"
    Object o = request.getAttribute("conn");
    if (o instanceof Connection) conn = (Connection) o;

    if (conn == null) {
        out.println("<div style='color:red'>Database connection is null. Check dbconnect.jsp (it must set request attribute 'conn').</div>");
    } else {
        String q =
            "SELECT a.username, f.farmer_id, f.name AS farmer_name, f.phone AS farmer_phone, f.city AS farmer_city, f.profile_image AS farmer_image, " +
            "b.buyer_id, b.name AS buyer_name, b.phone AS buyer_phone, b.city AS buyer_city, b.profile_image AS buyer_image, " +
            "s.supplier_id, s.name AS supplier_name, s.phone AS supplier_phone, s.city AS supplier_city, s.profile_image AS supplier_image " +
            "FROM account a " +
            "LEFT JOIN account_farmer af ON a.account_id = af.account_id " +
            "LEFT JOIN farmer f ON af.farmer_id = f.farmer_id " +
            "LEFT JOIN account_buyer ab ON a.account_id = ab.account_id " +
            "LEFT JOIN buyer b ON ab.buyer_id = b.buyer_id " +
            "LEFT JOIN account_supplier asup ON a.account_id = asup.account_id " +
            "LEFT JOIN supplier s ON asup.supplier_id = s.supplier_id " +
            "WHERE a.account_id = ?";

        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            ps = conn.prepareStatement(q);
            ps.setInt(1, accId);
            rs = ps.executeQuery();
            if (rs.next()) {
                String username = rs.getString("username");
                String role = "user";
                String displayName = username;
                String phone = null;
                String city = null;
                String img = null;

                int farmerId = rs.getInt("farmer_id");
                if (!rs.wasNull() && farmerId > 0) {
                    role = "farmer";
                    displayName = rs.getString("farmer_name");
                    phone = rs.getString("farmer_phone");
                    city = rs.getString("farmer_city");
                    img = rs.getString("farmer_image");
                } else {
                    int buyerId = rs.getInt("buyer_id");
                    if (!rs.wasNull() && buyerId > 0) {
                        role = "buyer";
                        displayName = rs.getString("buyer_name");
                        phone = rs.getString("buyer_phone");
                        city = rs.getString("buyer_city");
                        img = rs.getString("buyer_image");
                    } else {
                        int supplierId = rs.getInt("supplier_id");
                        if (!rs.wasNull() && supplierId > 0) {
                            role = "supplier";
                            displayName = rs.getString("supplier_name");
                            phone = rs.getString("supplier_phone");
                            city = rs.getString("supplier_city");
                            img = rs.getString("supplier_image");
                        }
                    }
                }

                out.println("<div class='profile-box'>");
                out.println("<div class='avatar'>");
                if (img != null && img.trim().length() > 0) {
                    out.println("<img src='images/" + img + "' alt='avatar' style='max-width:120px;'>");
                } else {
                    out.println("<img src='images/default-avatar.png' alt='avatar' style='max-width:120px;'>");
                }
                out.println("</div>");
                out.println("<div class='meta'>");
                out.println("<h2>" + (displayName != null ? displayName : username) + "</h2>");
                out.println("<p>Username: " + username + "</p>");
                out.println("<p>Role: " + role + "</p>");
                out.println("<p>Phone: " + (phone == null ? "-" : phone) + "</p>");
                out.println("<p>City: " + (city == null ? "-" : city) + "</p>");
                out.println("<p><a href='profile_update.jsp'>Edit profile</a></p>");
                out.println("</div></div>");
            } else {
                out.println("<div>Profile not found for account id: " + accId + "</div>");
            }
        } finally {
            try { if (rs != null) rs.close(); } catch(Exception ex) {}
            try { if (ps != null) ps.close(); } catch(Exception ex) {}
            // DON'T close conn here ? dbconnect.jsp should manage lifecycle or a filter/footer should close.
        }
    }
} catch(Exception ex) {
    out.println("<pre style='color:red'>Server error: " + ex.getMessage() + "</pre>");
}
%>
