<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width,initial-scale=1"/>
    <title>Contact Us - Agri E-Commerce</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"/>

    <!-- Custom CSS (এই ফাইলটি তৈরি করতে হবে) -->
    <link rel="stylesheet" href="css/contact.css"/>
</head>
<body>

    <!-- Navbar (আপনার সাইটের অন্য পেজ থেকে কপি করে নিতে পারেন) -->
    <!-- আমি এখানে একটি বেসিক Navbar দিয়ে দিচ্ছি -->
    <nav class="navbar navbar-expand-lg navbar-dark" style="background: linear-gradient(90deg,#2e7d32,#66bb6a);">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="${pageContext.request.contextPath}/index.jsp">
                <span class="logo-circle me-2">🌿</span>
                <div>
                    <div class="brand-title">Agri E-Commerce</div>
                    <div class="brand-sub">Supply Chain & Marketplace</div>
                </div>
            </a>
            <div class="ms-auto">
                 <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-light btn-sm">Back to Home</a>
            </div>
        </div>
    </nav>

    <!-- Main Contact Section -->
    <main class="contact-section">
        <div class="container">
            <div class="header-text text-center">
                <h1 class="fw-bold">Meet The Team</h1>
                <p class="text-muted">We are passionate professionals dedicated to this project.</p>
            </div>

            <div class="row justify-content-center g-4">
                <!-- Evana Hossain Oishi's Card -->
                <div class="col-lg-5 col-md-8">
                    <div class="contact-card">
                        <div class="profile-icon">👩‍💻</div>
                        <h3 class="card-name">Evana Hossain Oishi</h3>
                        <p class="card-institution">Bangladesh University of Professionals</p>
                        <hr class="card-divider">
                        <ul class="contact-details">
                            <li>
                                <i class="fas fa-envelope"></i>
                                <a href="mailto:evanaoishi765@gmail.com">evanaoishi765@gmail.com</a>
                            </li>
                            <li>
                                <i class="fas fa-phone"></i>
                                <a href="tel:01975081344">01975081344</a>
                            </li>
                        </ul>
                    </div>
                </div>

                <!-- Shakik Zaman Swopnil's Card -->
                <div class="col-lg-5 col-md-8">
                    <div class="contact-card">
                        <div class="profile-icon">👨‍💻</div>
                        <h3 class="card-name">Shakik Zaman Swopnil</h3>
                        <p class="card-institution">Bangladesh University of Professionals</p>
                        <hr class="card-divider">
                        <ul class="contact-details">
                            <li>
                                <i class="fas fa-envelope"></i>
                                <a href="mailto:shakikzaman066@gmail.com">shakikzaman066@gmail.com</a>
                            </li>
                            <li>
                                <i class="fas fa-phone"></i>
                                <a href="tel:01700525763">01700525763</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer (আপনার সাইটের অন্য পেজ থেকে কপি করে নিতে পারেন) -->
    <footer class="bg-dark text-white pt-3 pb-4 mt-5">
        <div class="container text-center">
             &copy; 2025 Agri E-Commerce. All rights reserved.
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>