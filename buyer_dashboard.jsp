<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    // Security Check: If the user is not logged in or their role is not 'buyer',
    // they will be redirected to the login page. This prevents unauthorized access.
    if (session.getAttribute("username") == null || !"buyer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return; // Stop further execution of this page
    }

    // Get the user's full name from the session to display a welcome message.
    String fullName = (String) session.getAttribute("fullName");
    
    // If for some reason the full name is not in the session, use the username as a fallback.
    if (fullName == null || fullName.trim().isEmpty()) {
        fullName = (String) session.getAttribute("username");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Buyer Dashboard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', Arial, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 20px;
        }

        .dashboard-container {
            max-width: 1100px;
            margin: 20px auto;
        }

        .welcome-header {
            background: linear-gradient(135deg, #2C7A4B, #225e3a);
            color: white;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(44, 122, 75, 0.3);
            margin-bottom: 30px;
        }

        .welcome-header h1 {
            margin: 0;
            font-size: 32px;
            font-weight: 700;
        }

        .welcome-header p {
            margin: 5px 0 0;
            font-size: 16px;
            opacity: 0.9;
        }
        
        h2 {
            font-size: 24px;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }

        .card-link {
            background-color: white;
            padding: 30px;
            border-radius: 12px;
            text-decoration: none;
            color: #333;
            font-size: 18px;
            font-weight: 600;
            text-align: center;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            border-left: 5px solid #2C7A4B;
        }

        .card-link:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
            color: #2C7A4B;
        }

        .logout-section {
            margin-top: 40px;
            text-align: right;
        }

        .logout-link {
            text-decoration: none;
            color: #e74c3c;
            font-weight: 600;
            background-color: #fff;
            padding: 10px 20px;
            border-radius: 8px;
            border: 1px solid #ffebee;
            transition: all 0.3s ease;
        }
        .logout-link:hover {
            background-color: #e74c3c;
            color: white;
            border-color: #e74c3c;
        }
    </style>
</head>
<body>

<div class="dashboard-container">
    <div class="welcome-header">
        <h1>Welcome, <%= fullName %>!</h1>
        <p>You are logged in as a Buyer. Here are some quick links to get you started.</p>
    </div>

    <h2>Your Dashboard</h2>
    <div class="dashboard-grid">
        <a href="buyer_profile.jsp" class="card-link">View My Profile</a>
        <a href="product_list.jsp" class="card-link">Browse Products</a>
        <a href="cart.jsp" class="card-link">View My Cart</a>
        <a href="order_history.jsp" class="card-link">My Order History</a>
    </div>

    <div class="logout-section">
        <a href="logout.jsp" class="logout-link">Logout</a>
    </div>
</div>

</body>
</html>