<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Order" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Placed – Cravings Dindigul</title>
    <link rel="stylesheet" href="css/style.css?v=3">
</head>
<body>

<nav class="navbar">
    <div class="container nav-inner">
        <a href="restaurants" class="brand-link">
            <img src="images/logo/cravings-logo.svg" alt="Cravings Logo" height="40">
        </a>
        <ul class="nav-links">
            <li><a href="restaurants">Home</a></li>
            <li><a href="cart">Cart</a></li>
        </ul>
    </div>
</nav>

<main class="section">
    <div class="container" style="max-width:600px;">
        <%
            Order order = (Order) request.getAttribute("order");
            if (order == null) {
        %>
            <div class="empty-state">
                <h3>Order not found</h3>
                <a href="restaurants" class="add-cart-btn" style="text-decoration:none;display:inline-block;margin-top:12px;">Back to Home</a>
            </div>
        <%
            } else {
        %>
            <div class="cart-box" style="text-align:center;padding:36px 28px;">
                <div style="font-size:3.5rem;margin-bottom:10px;">✅</div>
                <h2 style="color:var(--open-text);margin-bottom:8px;">Order placed successfully!</h2>
                <p class="section-subtitle" style="margin-bottom:20px;">
                    Thank you for ordering with Cravings Dindigul.
                </p>

                <div style="text-align:left;background:var(--bg);padding:16px;border-radius:10px;border:1px solid var(--border);margin-bottom:20px;">
                    <div class="bill-row"><span>Order ID</span><strong>#<%= order.getOrderId() %></strong></div>
                    <div class="bill-row"><span>Restaurant</span><strong><%= order.getRestaurantName() %></strong></div>
                    <div class="bill-row"><span>Status</span><strong><%= order.getOrderStatus() %></strong></div>
                    <div class="bill-row"><span>Total Paid</span><strong>&#8377;<%= order.getTotalAmount() %></strong></div>
                    <div style="margin-top:8px;font-size:0.88rem;color:var(--muted);">
                        <strong>Delivery Address:</strong> <%= order.getDeliveryAddress() %>
                    </div>
                </div>

                <div style="display:flex;gap:12px;">
                    <a href="orders" class="checkout-cta" style="background:var(--open-text);text-decoration:none;flex:1;">
                        View Order History
                    </a>
                    <a href="restaurants" class="checkout-cta" style="background:var(--primary);text-decoration:none;flex:1;">
                        Order More Food
                    </a>
                </div>
            </div>
        <%
            }
        %>
    </div>
</main>

</body>
</html>
