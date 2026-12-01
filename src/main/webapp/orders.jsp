<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Order" %>
<%@ page import="model.OrderItem" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order History – Cravings Dindigul</title>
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
            <li><a href="orders" class="active">Orders</a></li>
            <li><a href="profile">Profile</a></li>
        </ul>
    </div>
</nav>

<main class="section">
    <div class="container" style="max-width:780px;">
        <div class="section-header">
            <h2>Your Order History</h2>
            <a href="restaurants" class="back-link">&larr; Back to Restaurants</a>
        </div>

        <%
            @SuppressWarnings("unchecked")
            List<Order> orders = (List<Order>) request.getAttribute("orders");
            if (orders == null || orders.isEmpty()) {
        %>
            <div class="empty-state">
                <h3>No orders placed yet</h3>
                <p>Explore Dindigul restaurants and place your first order!</p>
                <br>
                <a href="restaurants" class="add-cart-btn" style="text-decoration:none;display:inline-block;">Browse Restaurants</a>
            </div>
        <%
            } else {
                for (Order o : orders) {
        %>
            <div class="cart-box" style="margin-bottom:16px;">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;flex-wrap:wrap;gap:8px;">
                    <h3>Order #<%= o.getOrderId() %> &mdash; <%= o.getRestaurantName() %></h3>
                    <span class="avail-badge avail-yes"><%= o.getOrderStatus() %></span>
                </div>
                <% if (o.getItems() != null && !o.getItems().isEmpty()) { %>
                    <div style="border-top:1px dashed var(--border);border-bottom:1px dashed var(--border);padding:8px 0;margin-bottom:10px;">
                        <% for (OrderItem oi : o.getItems()) { %>
                            <div class="bill-row">
                                <span><%= oi.getItemName() %> &times; <%= oi.getQuantity() %> (&#8377;<%= oi.getUnitPrice() %> each)</span>
                                <span>&#8377;<%= oi.getSubtotal() %></span>
                            </div>
                        <% } %>
                    </div>
                <% } %>
                <div class="bill-row">
                    <span>Total Paid</span>
                    <strong>&#8377;<%= o.getTotalAmount() %></strong>
                </div>
                <div class="bill-row">
                    <span>Placed On</span>
                    <span><%= o.getOrderDate() %></span>
                </div>
                <div style="font-size:0.88rem;color:var(--muted);margin-top:6px;">
                    <strong>Delivery Address:</strong> <%= o.getDeliveryAddress() %>
                </div>
            </div>
        <%
                }
            }
        %>
    </div>
</main>

</body>
</html>
