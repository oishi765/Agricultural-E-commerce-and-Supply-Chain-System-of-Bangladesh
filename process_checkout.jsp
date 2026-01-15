<%@ page import="java.sql.*" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Processing</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; padding: 20px; text-align: center; }
        .container { background-color: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); max-width: 600px; margin: 50px auto; }
        h2 { color: #333; margin-bottom: 20px; }
        p { color: #555; line-height: 1.6; }
        .success { color: #28a745; font-weight: bold; }
        .error { color: #dc3545; font-weight: bold; }
        a { color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Order Processing Result</h2>
        <%
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String address = request.getParameter("address");
            String city = request.getParameter("city");
            String zipCode = request.getParameter("zipCode");
            String country = request.getParameter("country");
            String paymentMethod = request.getParameter("paymentMethod");
            String grandTotalStr = request.getParameter("grandTotal");
            double grandTotal = 0.0;
            if (grandTotalStr != null && !grandTotalStr.isEmpty()) {
                grandTotal = Double.parseDouble(grandTotalStr);
            }

            // Payment-specific details (example for illustration)
            String cardNumber = request.getParameter("cardNumber");
            String expiryDate = request.getParameter("expiryDate");
            String cvv = request.getParameter("cvv");
            String bkashNumber = request.getParameter("bkashNumber");
            String rocketNumber = request.getParameter("rocketNumber");
            String transactionId = request.getParameter("transactionId"); // For bank transfer

            boolean orderSuccess = false;
            String message = "";
            
            // --- Database Connection and Operations (Example - YOU MUST SECURE THIS!) ---
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            String dbURL = "jdbc:mysql://localhost:3306/oishi8622"; // Replace with your DB URL
            String dbUser = "root"; // Replace with your DB username
            String dbPassword = ""; // Replace with your DB password (empty for XAMPP default)

            int orderId = -1; // Initialize orderId here

            try {
                // Load JDBC Driver (ensure you have the MySQL Connector/J JAR in your classpath)
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);
                
                // IMPORTANT: In a real application, buyer_id would come from a logged-in user's session
                // For this example, let's hardcode a buyer_id. You need to fetch this from login.
                int buyerId = 1; // Example buyer ID (Shakik)

                // 1. Insert into 'orders' table
                String insertOrderSQL = "INSERT INTO orders (buyer_id, total_amount, status, created_at, shipping_address) VALUES (?, ?, ?, NOW(), ?)";
                pstmt = conn.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS);
                pstmt.setInt(1, buyerId);
                pstmt.setDouble(2, grandTotal);
                pstmt.setString(3, "pending"); // Initial status
                pstmt.setString(4, address + ", " + city + ", " + zipCode + ", " + country);
                
                int rowsAffected = pstmt.executeUpdate();
                

                if (rowsAffected > 0) {
                    rs = pstmt.getGeneratedKeys();
                    if (rs.next()) {
                        orderId = rs.getInt(1); // orderId gets its value here
                        message += "Order #" + orderId + " placed successfully. ";
                        orderSuccess = true;

                        // 2. Insert into 'payment' table
                        String paymentStatus = "pending"; // Default
                        if ("cash_on_delivery".equals(paymentMethod)) {
                            paymentStatus = "pending"; // COD is always pending initially
                        } else {
                            // In a real scenario, integrate with payment gateway here
                            // For now, assume success for non-COD for simplicity
                            paymentStatus = "paid"; // This would be dynamic from gateway callback
                        }

                        String insertPaymentSQL = "INSERT INTO payment (order_id, amount, method, status, paid_at) VALUES (?, ?, ?, ?, ?)";
                        pstmt = conn.prepareStatement(insertPaymentSQL);
                        pstmt.setInt(1, orderId);
                        pstmt.setDouble(2, grandTotal);
                        pstmt.setString(3, paymentMethod);
                        pstmt.setString(4, paymentStatus);
                        
                        if ("paid".equals(paymentStatus)) {
                             // Set paid_at to current timestamp if status is 'paid'
                            pstmt.setTimestamp(5, new Timestamp(System.currentTimeMillis()));
                        } else {
                            pstmt.setNull(5, java.sql.Types.TIMESTAMP); // Null if not yet paid
                        }
                       
                        pstmt.executeUpdate();
                        message += "Payment method (" + paymentMethod + ") recorded with status: " + paymentStatus + ".";

                        // 3. Update Inventory (Highly simplified, you'd iterate through cart items)
                        // This part needs to be much more robust. You'd get cart items from session.
                        // For demonstration, let's assume you're processing the banana from the image.
                        // Product ID for Banana (Cavendish) from your data is 5.
                        int productIdToUpdate = 5; // Assuming the cart only had bananas
                        int quantityPurchased = 1; // Assuming 1 banana was purchased from the cart image

                        // Decrease inventory quantity
                        String updateInventorySQL = "UPDATE inventory SET quantity = quantity - ?, last_updated = NOW() WHERE product_id = ?";
                        pstmt = conn.prepareStatement(updateInventorySQL);
                        pstmt.setInt(1, quantityPurchased);
                        pstmt.setInt(2, productIdToUpdate);
                        pstmt.executeUpdate();
                        message += " Inventory updated.";
                        
                        // 4. (Optional) Insert into order_item (you'd loop through actual cart items here)
                        // For example, if you had a banana in the cart:
                        String insertOrderItemSQL = "INSERT INTO order_item (order_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?)";
                        pstmt = conn.prepareStatement(insertOrderItemSQL);
                        pstmt.setInt(1, orderId);
                        pstmt.setInt(2, productIdToUpdate); // Banana
                        pstmt.setInt(3, quantityPurchased);
                        pstmt.setDouble(4, 28.00); // Price of banana
                        pstmt.executeUpdate();
                        message += " Order item added.";

                        // Clear cart (in a real app, this would involve session management)
                        // session.removeAttribute("cart"); 
                        // message += " Your cart has been cleared.";

                    } else {
                        // This block means order was inserted but its ID couldn't be retrieved.
                        message = "Failed to retrieve order ID.";
                        orderSuccess = false;
                    }
                } else {
                    // This block means no rows were affected by the order insert.
                    message = "Failed to create order.";
                    orderSuccess = false;
                }

            } catch (ClassNotFoundException e) {
                message = "Database driver not found: " + e.getMessage();
                orderSuccess = false;
            } catch (SQLException e) {
                message = "Database error: " + e.getMessage();
                orderSuccess = false;
                // Rollback transaction in case of error (important for integrity)
                try {
                    if (conn != null) conn.rollback();
                } catch (SQLException ex) {
                    System.err.println("Rollback failed: " + ex.getMessage());
                }
            } catch (NumberFormatException e) {
                message = "Invalid grand total amount: " + e.getMessage();
                orderSuccess = false;
            } catch (Exception e) {
                message = "An unexpected error occurred: " + e.getMessage();
                orderSuccess = false;
            } finally {
                // Close resources
                try {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    System.err.println("Error closing resources: " + e.getMessage());
                }
            }
        %>

        <% if (orderSuccess) { %>
            <p class="success">Order placed successfully! Thank you for your purchase.</p>
            <p><%= message %></p>
            <p><a href="index.jsp">Continue Shopping</a></p>
            <p><a href="order_details.jsp?orderId=<%= orderId %>">View Order Details</a></p>
        <% } else { %>
            <p class="error">There was an error processing your order.</p>
            <p>Error details: <%= message %></p>
            <p>Please <a href="checkout.jsp">try again</a> or contact support.</p>
        <% } %>
    </div>
</body>
</html>