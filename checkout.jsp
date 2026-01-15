<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complete Your Purchase | AgriEcom</title>
    
    <!-- Google Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* ---- SOBER & CLEAN THEME CSS (Start) ---- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            /* ব্যাকগ্রাউন্ড কালার: Sober Off-White */
            background-color: #f4f6f8; 
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .checkout-container {
            width: 100%;
            max-width: 1100px;
            background: #ffffff;
            border-radius: 15px;
            /* শ্যাডো একটু হালকা করা হয়েছে যাতে ক্লিন লুক আসে */
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            display: grid;
            grid-template-columns: 1.5fr 1fr; /* বামে ফর্ম, ডানে বিল */
        }

        /* বাম পাশের ডিজাইন (সাদা) */
        .form-section {
            padding: 50px;
            background-color: #ffffff;
        }

        .header-title {
            color: #2c3e50; /* গাঢ় নীলচে ধূসর */
            font-size: 26px;
            font-weight: 600;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .header-title i {
            color: #2e7d32; /* আইকনের কালার গ্রিন রাখা হয়েছে */
        }

        .sub-title {
            color: #7f8c8d;
            margin-bottom: 35px;
            font-size: 14px;
        }

        h3 {
            color: #34495e;
            margin: 30px 0 20px;
            font-size: 16px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid #eceff1;
            padding-bottom: 10px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .row {
            display: flex;
            gap: 20px;
        }

        .row .input-group {
            flex: 1;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #555;
            font-size: 13px;
        }

        input, select, textarea {
            width: 100%;
            padding: 14px 15px;
            border: 1px solid #dde1e6; /* বর্ডার খুব হালকা */
            border-radius: 8px;
            font-size: 14px;
            color: #333;
            transition: 0.3s;
            background: #fdfdfd;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #2e7d32;
            background: #fff;
            outline: none;
            box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.1);
        }

        /* পেমেন্ট অপশন */
        .payment-box {
            background: #f9fbf9;
            padding: 20px;
            border-radius: 8px;
            margin-top: 15px;
            border: 1px solid #e0e0e0;
            display: none;
            animation: fadeIn 0.4s;
        }

        /* ডান পাশের ডিজাইন (Order Summary - Deep Green) */
        .summary-section {
            /* ডান পাশে সলিড প্রফেশনাল গ্রিন */
            background-color: #2e7d32; 
            color: white;
            padding: 50px 40px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
        }

        /* পাতার ওয়াটারমার্ক (হালকা করে) */
        .summary-section::before {
            content: "\f06c"; 
            font-family: "Font Awesome 6 Free";
            font-weight: 900;
            position: absolute;
            top: -30px;
            right: -30px;
            font-size: 200px;
            color: rgba(255, 255, 255, 0.05); /* খুব হালকা */
            transform: rotate(20deg);
            pointer-events: none;
        }

        .summary-title {
            font-size: 20px;
            font-weight: 500;
            margin-bottom: 30px;
            border-bottom: 1px solid rgba(255,255,255,0.2);
            padding-bottom: 20px;
        }

        .bill-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 18px;
            font-size: 15px;
            color: #e8f5e9;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
            padding-top: 25px;
            border-top: 1px solid rgba(255,255,255,0.2);
            font-size: 26px;
            font-weight: 600;
            color: #fff;
        }

        .place-order-btn {
            background: #ffffff;
            color: #2e7d32;
            width: 100%;
            padding: 16px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 40px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .place-order-btn:hover {
            transform: translateY(-2px);
            background: #f1f8e9;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-5px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* রেসপন্সিভ */
        @media (max-width: 768px) {
            .checkout-container {
                grid-template-columns: 1fr;
            }
            .summary-section {
                padding: 40px 30px;
                order: -1; 
            }
            .form-section {
                padding: 30px;
            }
        }
    </style>
</head>
<body>

    <div class="checkout-container">
        
        <!-- বাম পাশ: ফর্ম -->
        <div class="form-section">
            <h1 class="header-title"><i class="fas fa-leaf"></i> AgriEcom Checkout</h1>
            <p class="sub-title">Complete your order with simple details.</p>

            <form action="process_checkout.jsp" method="post">
                
                <h3>Shipping Details</h3>
                
                <div class="input-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" placeholder="Ex: Rahim Uddin" required>
                </div>
                
                <div class="input-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="rahim@example.com" required>
                </div>

                <div class="input-group">
                    <label>Address</label>
                    <textarea name="address" rows="2" placeholder="House, Road, Area..." required></textarea>
                </div>

                <div class="row">
                    <div class="input-group">
                        <label>City</label>
                        <input type="text" name="city" placeholder="Dhaka" required>
                    </div>
                    <div class="input-group">
                        <label>Zip Code</label>
                        <input type="text" name="zipCode" placeholder="1212" required>
                    </div>
                </div>

                <h3>Payment Options</h3>
                <div class="input-group">
                    <select id="paymentMethod" name="paymentMethod" required onchange="togglePayment()">
                        <option value="">-- Select Payment Method --</option>
                        <option value="cod">Cash On Delivery (COD)</option>
                        <option value="bkash">Bkash Payment</option>
                        <option value="card">Credit/Debit Card</option>
                    </select>
                </div>

                <!-- ডায়নামিক পেমেন্ট মেসেজ -->
                <div id="codBox" class="payment-box">
                    <p style="font-size: 14px; color: #555;"><i class="fas fa-hand-holding-dollar"></i> Pay with cash upon delivery.</p>
                </div>

                <div id="bkashBox" class="payment-box">
                    <label>Bkash Wallet Number</label>
                    <input type="text" name="bkashNumber" placeholder="017xxxxxxxx">
                </div>

                <div id="cardBox" class="payment-box">
                    <label>Card Number</label>
                    <input type="text" placeholder="xxxx-xxxx-xxxx-xxxx">
                    <div class="row" style="margin-top: 15px;">
                        <input type="text" placeholder="MM/YY">
                        <input type="text" placeholder="CVC">
                    </div>
                </div>
        </div>

        <!-- ডান পাশ: অর্ডার সামারি -->
        <div class="summary-section">
            <div>
                <h2 class="summary-title">Order Summary</h2>
                
                <!-- আইটেম লিস্ট -->
                <div class="bill-row">
                    <span>Subtotal</span>
                    <span>28.00 BDT</span>
                </div>
                <div class="bill-row">
                    <span>Shipping Cost</span>
                    <span>50.00 BDT</span>
                </div>
                <div class="bill-row">
                    <span>Tax (0%)</span>
                    <span>0.00 BDT</span>
                </div>
                
                <!-- লাইন -->
                <div style="border-top: 1px dashed rgba(255,255,255,0.3); margin: 20px 0;"></div>
            </div>

            <div>
                <div class="total-row">
                    <span>Total</span>
                    <span>78.00 BDT</span>
                </div>
                
                <button type="submit" class="place-order-btn">
                    Place Order Now <i class="fas fa-arrow-right" style="margin-left: 5px;"></i>
                </button>
            </div>
            </form> <!-- ফর্ম শেষ -->
        </div>

    </div>

    <script>
        function togglePayment() {
            document.getElementById('codBox').style.display = 'none';
            document.getElementById('bkashBox').style.display = 'none';
            document.getElementById('cardBox').style.display = 'none';

            var method = document.getElementById('paymentMethod').value;

            if(method === 'cod') {
                document.getElementById('codBox').style.display = 'block';
            } else if(method === 'bkash') {
                document.getElementById('bkashBox').style.display = 'block';
            } else if(method === 'card') {
                document.getElementById('cardBox').style.display = 'block';
            }
        }
    </script>

</body>
</html>