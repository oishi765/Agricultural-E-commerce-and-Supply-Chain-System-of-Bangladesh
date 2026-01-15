<!DOCTYPE html>
<html>
<head>
    <title>Order Successful</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <div class="page-wrap">
        <div class="order-status-container success">
            <h2>Thank You! Your Order Has Been Placed.</h2>
            <p>Your Order ID is: <strong>#<%= request.getParameter("orderId") %></strong></p>
            <p>We will contact you shortly for confirmation.</p>
            <a href="product_list.jsp" class="btn btn-primary">Continue Shopping</a>
        </div>
    </div>
</body>
</html>