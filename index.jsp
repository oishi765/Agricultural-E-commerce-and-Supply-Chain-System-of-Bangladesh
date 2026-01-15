<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>Agri E-Commerce & Supply Chain</title>

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

  <!-- Google font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Dancing+Script:wght@500;600&display=swap" rel="stylesheet">

  <!-- Custom CSS -->
  <link rel="stylesheet" href="css/style.css"/>

  <!-- Inline hero background -->
  <style>
    .hero {
      background-image: url('${pageContext.request.contextPath}/images/hero.jpg');
    }
  </style>
</head>
<body>

<!-- NAVBAR (Sign up বাটনসহ) -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background: linear-gradient(90deg,#2e7d32,#66bb6a);">
  <div class="container">
    <a class="navbar-brand d-flex align-items-center" href="${pageContext.request.contextPath}/index.jsp">
      <span class="logo-circle me-2">🌿</span>
      <div>
        <div class="brand-title">Agri E-Commerce</div>
        <div class="brand-sub">Supply Chain & Marketplace</div>
      </div>
    </a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMain">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navMain">
      <ul class="navbar-nav ms-auto align-items-lg-center">
        <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/product_list.jsp">Products</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/farmer_dashboard.jsp">Farmers</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/buyer_dashboard.jsp">Buyers</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/supplier_dashboard.jsp">Suppliers</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/order_history.jsp">Orders</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/contact.jsp">Contact</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login.jsp">Login</a></li>

        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">More</a>
          <ul class="dropdown-menu dropdown-menu-end">
            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/inventory_dashboard.jsp">Analytics</a></li>
            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/warehouse_dashboard.jsp">Warehouse</a></li>
            <li><hr class="dropdown-divider"/></li>
            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin_dashboard.jsp">Admin</a></li>
          </ul>
        </li>

        <li class="nav-item ms-2 d-none d-lg-block">
          <form class="d-flex" role="search" onsubmit="return false;">
            <input class="form-control form-control-sm me-2" type="search" placeholder="Search product or farmer" aria-label="Search">
            <button class="btn btn-sm btn-warning">Search</button>
          </form>
        </li>

        <!-- ***পরিবর্তিত অংশ*** -->
        <li class="nav-item ms-3">
          <a class="btn btn-outline-light btn-sm rounded-pill" href="${pageContext.request.contextPath}/register.jsp">
            <span class="me-1">👤</span>
            <small>Sign up</small>
          </a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<!-- HERO -->
<header class="hero d-flex align-items-center">
  <div class="hero-ribbon">Fresh • Local • Fair</div>
  <div class="overlay"></div>
  <div class="container text-center hero-inner text-white">
    <h1 class="display-5 fw-bold">Grow. Connect. Sell — <span class="accent">Agri E-Commerce</span></h1>
    <p class="lead mt-3">A sustainable marketplace & supply chain connecting farmers, suppliers and buyers nationwide.</p>
    <div class="mt-4">
      <a href="${pageContext.request.contextPath}/product_list.jsp" class="btn btn-lg btn-warning me-2">Explore Products</a>
      <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-lg btn-outline-light">Become a Farmer</a>
    </div>
    <div class="scroll-down mt-5">
      <a href="#partners"><span>↓</span> Scroll</a>
    </div>
  </div>
</header>

<!-- PARTNERS -->
<section id="partners" class="py-5">
  <div class="container">
    <div class="text-center mb-4">
      <h2 class="fw-bold text-success">Our Key Partners</h2>
      <p class="text-muted">We support transparent pricing, fast delivery and organic produce</p>
    </div>

    <div class="row g-4">
      <div class="col-md-4">
        <div class="card feature-card h-100">
          <div class="card-body">
            <h5 class="card-title text-success">👨‍🌾 Farmers</h5>
            <p class="card-text">Local growers offering seasonal and organic crops. Farm-to-market traceability included.</p>
            <a href="${pageContext.request.contextPath}/farmer_dashboard.jsp" class="btn btn-outline-success btn-sm">View Farmers</a>
          </div>
        </div>
      </div>

      <div class="col-md-4">
        <div class="card feature-card h-100">
          <div class="card-body">
            <h5 class="card-title text-warning">🛒 Buyers</h5>
            <p class="card-text">Shops, wholesalers and exporters buying directly from producers — fair pricing model.</p>
            <a href="${pageContext.request.contextPath}/buyer_dashboard.jsp" class="btn btn-outline-warning btn-sm">View Buyers</a>
          </div>
        </div>
      </div>

      <div class="col-md-4">
        <div class="card feature-card h-100">
          <div class="card-body">
            <h5 class="card-title text-success">🚚 Suppliers</h5>
            <p class="card-text">Cold-chain logistics and transport providers for timely delivery and reduced waste.</p>
            <a href="${pageContext.request.contextPath}/suppliers_dashboard.jsp" class="btn btn-outline-success btn-sm">View Suppliers</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer class="bg-dark text-white pt-3 pb-4">
  <div class="container d-flex justify-content-between align-items-center flex-wrap">
    <div class="text-start">
      &copy; 2025 Agri E-Commerce. All rights reserved. <br>
      <span class="small">Made with ❤️ for farmers</span>
    </div>

    <div class="designed-by-footer text-end">
      🌾 Designed by <span>Oishi & Zaman</span>
    </div>
  </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>