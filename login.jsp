<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.math.BigInteger, java.security.MessageDigest, java.nio.charset.StandardCharsets" %>

<%!
    // SHA-256 helper for password hashing (placeholder)
    public String hashPassword(String input) {
        if (input == null) return null;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(input.getBytes(StandardCharsets.UTF_8));
            BigInteger number = new BigInteger(1, digest);
            StringBuilder hex = new StringBuilder(number.toString(16));
            while (hex.length() < 64) hex.insert(0, '0');
            return hex.toString();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
%>

<%
    String message = "";
    String debugMessage = ""; // optional debug info (will be shown on page when not empty)

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String dbName = "oishi8622";
        String dbUser = "root";
        String dbPass = "oishi123";
        String url = "jdbc:mysql://localhost:3306/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
        String driver = "com.mysql.cj.jdbc.Driver";

        try {
            Class.forName(driver);
            conn = DriverManager.getConnection(url, dbUser, dbPass);

            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String trimmedPassword = (password != null) ? password.trim() : "";

            if (username == null || username.trim().isEmpty() || trimmedPassword.isEmpty()) {
                message = "⚠️ Username and password are required.";
            } else {
                username = username.trim();

                String role = null;
                int userId = -1;
                String fullName = null;
                String storedHash = "";

                // 1) Check buyer table
                ps = conn.prepareStatement("SELECT id, full_name, password_hash FROM buyer WHERE username = ?");
                ps.setString(1, username);
                rs = ps.executeQuery();
                if (rs.next()) {
                    role = "buyer";
                    userId = rs.getInt("id");
                    fullName = rs.getString("full_name");
                    storedHash = rs.getString("password_hash");
                }
                rs.close();
                ps.close();

                // 2) If not found, check farmer
                if (role == null) {
                    ps = conn.prepareStatement("SELECT id, full_name, password_hash FROM farmer WHERE username = ?");
                    ps.setString(1, username);
                    rs = ps.executeQuery();
                    if (rs.next()) {
                        role = "farmer";
                        userId = rs.getInt("id");
                        fullName = rs.getString("full_name");
                        storedHash = rs.getString("password_hash");
                    }
                    rs.close();
                    ps.close();
                }

                // 3) If not found, check supplier
                if (role == null) {
                    ps = conn.prepareStatement("SELECT id, full_name, password_hash FROM supplier WHERE username = ?");
                    ps.setString(1, username);
                    rs = ps.executeQuery();
                    if (rs.next()) {
                        role = "supplier";
                        userId = rs.getInt("id");
                        fullName = rs.getString("full_name");
                        storedHash = rs.getString("password_hash");
                    }
                    rs.close();
                    ps.close();
                }

                // 4) If not found, check admin
                if (role == null) {
                    ps = conn.prepareStatement("SELECT id, full_name, password_hash FROM admin WHERE username = ?");
                    ps.setString(1, username);
                    rs = ps.executeQuery();
                    if (rs.next()) {
                        role = "admin";
                        userId = rs.getInt("id");
                        fullName = rs.getString("full_name");
                        storedHash = rs.getString("password_hash");
                    }
                    rs.close();
                    ps.close();
                }

                // Debug info - remove or comment out in production
                String enteredPasswordHash = hashPassword(trimmedPassword);
                debugMessage += "<p><b>Entered:</b> " + username + "</p>";
                debugMessage += "<p><b>Entered password SHA256:</b> " + enteredPasswordHash + "</p>";
                debugMessage += "<p><b>Stored hash:</b> " + (storedHash == null ? "" : storedHash) + "</p>";

                if (role != null && storedHash != null && !storedHash.isEmpty()) {
                    if (storedHash.equals(enteredPasswordHash)) {
                        // successful login
                        session.setAttribute("userId", userId);
                        session.setAttribute("username", username);
                        session.setAttribute("role", role);
                        session.setAttribute("fullName", fullName);

                        if ("buyer".equals(role)) {
                            response.sendRedirect("buyer_dashboard.jsp");
                        } else if ("farmer".equals(role)) {
                            response.sendRedirect("farmer_dashboard.jsp");
                        } else if ("supplier".equals(role)) {
                            response.sendRedirect("supplier_dashboard.jsp");
                        } else if ("admin".equals(role)) {
                            response.sendRedirect("admin_dashboard.jsp");
                        } else {
                            response.sendRedirect("index.jsp");
                        }
                        return;
                    } else {
                        message = "❌ Invalid username or password.";
                        debugMessage += "<p style='color:red'><b>Result:</b> Hash mismatch</p>";
                    }
                } else {
                    message = "❌ Invalid username or password.";
                    debugMessage += "<p style='color:red'><b>Result:</b> User not found</p>";
                }
            }

        } catch (Exception e) {
            message = "❗ Error: " + e.getMessage();
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
%>

<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Login - Agri Marketplace</title>

  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

  <!-- External CSS for login page -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body class="login-page">

  <div class="login-card" role="main" aria-labelledby="loginTitle">
    <h2 id="loginTitle">Login to Agri Marketplace</h2>

    <form method="post" autocomplete="off" novalidate>
      <div class="form-group">
        <label for="username">Username</label>
        <input id="username" name="username" type="text" required>
      </div>

      <div class="form-group">
        <label for="password">Password</label>
        <input id="password" name="password" type="password" required>
      </div>

      <button type="submit">Login</button>
    </form>

    <% if (message != null && !message.isEmpty()) { %>
      <div class="message <%= message.startsWith("❌") || message.startsWith("❗") ? "error" : "success" %>">
        <%= message %>
      </div>
    <% } %>

    <div class="register-link" style="text-align:center; margin-top:12px;">
      <a href="register.jsp">New here? Create an account</a>
    </div>

    <%-- Debug box: visible only when debugMessage is not empty. Remove before production. --%>
    <% if (debugMessage != null && !debugMessage.isEmpty()) { %>
      <div class="debug-box">
        <strong>Debug Info</strong>
        <div><%= debugMessage %></div>
      </div>
    <% } %>

  </div>

</body>
</html>
