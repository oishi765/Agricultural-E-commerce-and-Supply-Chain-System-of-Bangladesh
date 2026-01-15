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
    String dbName = "oishi8622";
    String dbUser = "root";
    String dbPass = "oishi123";
    String url = "jdbc:mysql://localhost:3306/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String driver = "com.mysql.cj.jdbc.Driver";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            Class.forName(driver);
            conn = DriverManager.getConnection(url, dbUser, dbPass);

            String role = request.getParameter("role");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String full_name = request.getParameter("full_name");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String city = request.getParameter("city");
            String village = request.getParameter("village");
            String national_id = request.getParameter("national_id");
            String farm_size_str = request.getParameter("farm_size");

            if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
                message = "⚠️ Username and password are required.";
            } else {
                conn.setAutoCommit(false);
                long newlyInsertedUserId = -1;
                String hashedPassword = hashPassword(password);

                if ("buyer".equalsIgnoreCase(role)) {
                    String sql = "INSERT INTO buyer (username, password_hash, full_name, email, phone, city, village, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())";
                    ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                    ps.setString(1, username);
                    ps.setString(2, hashedPassword);
                    ps.setString(3, full_name);
                    ps.setString(4, email);
                    ps.setString(5, phone);
                    ps.setString(6, city);
                    ps.setString(7, village);
                } else if ("farmer".equalsIgnoreCase(role)) {
                    double farm_size = (farm_size_str != null && !farm_size_str.isEmpty()) ? Double.parseDouble(farm_size_str) : 0.0;
                    String sql = "INSERT INTO farmer (username, password_hash, full_name, nid, phone, district, village, farm_size_decimal, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())";
                    ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                    ps.setString(1, username);
                    ps.setString(2, hashedPassword);
                    ps.setString(3, full_name);
                    ps.setString(4, national_id);
                    ps.setString(5, phone);
                    ps.setString(6, city);
                    ps.setString(7, village);
                    ps.setDouble(8, farm_size);
                } else if ("supplier".equalsIgnoreCase(role)) {
                    // minimal supplier insert example — adjust columns based on your schema
                    String sql = "INSERT INTO supplier (username, password_hash, full_name, email, phone, city, village, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())";
                    ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                    ps.setString(1, username);
                    ps.setString(2, hashedPassword);
                    ps.setString(3, full_name);
                    ps.setString(4, email);
                    ps.setString(5, phone);
                    ps.setString(6, city);
                    ps.setString(7, village);
                } else if ("admin".equalsIgnoreCase(role)) {
                    String sql = "INSERT INTO admin (username, password_hash, full_name, email, phone, city, created_at) VALUES (?, ?, ?, ?, ?, ?, NOW())";
                    ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                    ps.setString(1, username);
                    ps.setString(2, hashedPassword);
                    ps.setString(3, full_name);
                    ps.setString(4, email);
                    ps.setString(5, phone);
                    ps.setString(6, city);
                } else {
                    throw new Exception("Invalid role selected.");
                }

                int rowsAffected = ps.executeUpdate();
                if (rowsAffected > 0) {
                    rs = ps.getGeneratedKeys();
                    if (rs.next()) {
                        newlyInsertedUserId = rs.getLong(1);
                    }
                }
                if (rs != null) { rs.close(); rs = null; }
                if (ps != null) { ps.close(); ps = null; }

                if (newlyInsertedUserId > 0) {
                    String accountSql = "INSERT INTO account (user_type, user_id, account_balance, updated_at) VALUES (?, ?, ?, NOW())";
                    ps = conn.prepareStatement(accountSql);
                    ps.setString(1, role.toLowerCase());
                    ps.setLong(2, newlyInsertedUserId);
                    ps.setDouble(3, 0.00);
                    ps.executeUpdate();
                } else {
                    throw new Exception("Failed to create user profile. Could not get user ID.");
                }

                conn.commit();
                message = "✅ Registered successfully as " + role + "!";
            }
        } catch (java.sql.SQLIntegrityConstraintViolationException e) {
            if (conn != null) try { conn.rollback(); } catch (SQLException ex) {}
            message = "❌ Registration failed. The username or email might already exist.";
            e.printStackTrace();
        } catch (Exception e) {
            if (conn != null) try { conn.rollback(); } catch (SQLException ex) {}
            message = "❗ Registration error: " + e.getMessage();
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
  <title>Register - Agri Marketplace</title>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

  <!-- Option A: External CSS file (recommended). Uncomment next line if using external file -->
  <!-- <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css"> -->

  <!-- Inline CSS (works reliably with JSP expression for background) -->
  <style>
    html,body { height:100%; margin:0; font-family:"Poppins", Arial, sans-serif; }
    .register-page {
      min-height: 100vh;
      display:flex;
      align-items:center;
      justify-content:center;
      background-image: url('${pageContext.request.contextPath}/images/agri-bg.avif');
      background-size: cover;
      background-position: center;
      background-repeat: no-repeat;
      position: relative;
      padding: 36px 12px;
    }
    .register-page::before {
      content: "";
      position: absolute;
      inset: 0;
      background: rgba(6,18,9,0.34);
      z-index: 1;
    }

    .register-card {
      position: relative;
      z-index: 2;
      background: rgba(255,255,255,0.98);
      width: 420px;
      border-radius: 12px;
      padding: 30px 36px;
      box-shadow: 0 12px 40px rgba(0,0,0,0.12);
    }
    .register-card h2 { text-align:center; color:#2C7A4B; margin-bottom:18px; font-weight:700; }
    .form-group { margin-bottom:14px; }
    label { display:block; margin-bottom:6px; font-weight:600; color:#333; font-size:14px; }
    input, select { width:100%; padding:10px 12px; border-radius:8px; border:1px solid #e0e0e0; font-size:14px; background:#fff; box-sizing:border-box; }
    input:focus, select:focus { outline:none; border-color:#2C7A4B; box-shadow:0 0 0 4px rgba(44,122,75,0.12); }

    button[type="submit"] {
      width:100%; padding:12px; border-radius:8px; border:none; background:#2C7A4B;
      color:#fff; font-weight:700; font-size:16px; cursor:pointer;
    }
    button[type="submit"]:hover { background:#235a36; }

    .message { text-align:center; margin-top:14px; padding:10px; border-radius:6px; font-weight:600; }
    .success { color:#156619; background:#e8f5e9; }
    .error { color:#b00020; background:#ffebee; }

    .login-link { text-align:center; margin-top:12px; font-size:14px; }
    .login-link a { color:#2C7A4B; text-decoration:none; font-weight:600; }

    @media (max-width:520px) {
      .register-card { width:92%; padding:20px; }
    }
  </style>
</head>
<body class="register-page">
  <div class="register-card">
    <h2>Register to Agri Marketplace</h2>

    <form method="post" autocomplete="off">
      <div class="form-group">
        <label for="role">Role</label>
        <select name="role" id="role" required>
          <option value="buyer">Buyer</option>
          <option value="farmer">Farmer</option>
          <option value="supplier">Supplier</option>
          <option value="admin">Admin</option>
        </select>
      </div>

      <div class="form-group">
        <label for="username">Username</label>
        <input type="text" name="username" id="username" required>
      </div>

      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" name="password" id="password" required>
      </div>

      <div class="form-group">
        <label for="full_name">Full Name</label>
        <input type="text" name="full_name" id="full_name" required>
      </div>

      <div class="form-group">
        <label for="phone">Phone</label>
        <input type="text" name="phone" id="phone" placeholder="01XXXXXXXXX">
      </div>

      <div class="form-group">
        <label for="email">Email</label>
        <input type="email" name="email" id="email" placeholder="you@example.com">
      </div>

      <div class="form-group">
        <label for="city">City / District</label>
        <input type="text" name="city" id="city" placeholder="e.g. Sirajganj">
      </div>

      <div class="form-group">
        <label for="village">Village / Union</label>
        <input type="text" name="village" id="village" placeholder="Village name">
      </div>

      <div class="form-group">
        <label for="national_id">National ID (for farmer)</label>
        <input type="text" name="national_id" id="national_id" placeholder="NID">
      </div>

      <button type="submit">Register</button>
    </form>

    <% if (!message.isEmpty()) { %>
      <div class="message <%= (message.startsWith("❌") || message.startsWith("❗") || message.startsWith("⚠️")) ? "error" : "success" %>">
        <%= message %>
      </div>
    <% } %>

    <div class="login-link">
      <a href="login.jsp">Already registered? Login here</a>
    </div>
  </div>
</body>
</html>
