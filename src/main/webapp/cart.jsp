<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="model.Cart" %>
<%@ page import="model.CartItem" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart – Cravings Dindigul</title>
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
            <li><a href="login">Login</a></li>
            <li><a href="signup">Sign Up</a></li>
            <li><a href="cart" class="active">Cart</a></li>
            <li><a href="profile">Profile</a></li>
        </ul>
    </div>
</nav>

<main class="section">
    <div class="container">
        <div class="section-header">
            <h2>Secure Checkout &amp; Cart</h2>
            <a href="restaurants" class="back-link">&larr; Browse More Restaurants</a>
        </div>

        <%
            @SuppressWarnings("unchecked")
            List<Cart> activeCarts = (List<Cart>) request.getAttribute("activeCarts");
            Cart selectedCart = (Cart) request.getAttribute("selectedCart");
            @SuppressWarnings("unchecked")
            List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
            BigDecimal cartTotal = (BigDecimal) request.getAttribute("cartTotal");
            BigDecimal deliveryCharge = (BigDecimal) request.getAttribute("deliveryCharge");
            BigDecimal platformFee = (BigDecimal) request.getAttribute("platformFee");
            BigDecimal discount = (BigDecimal) request.getAttribute("discount");
            BigDecimal grandTotal = (BigDecimal) request.getAttribute("grandTotal");

            if (activeCarts == null || activeCarts.isEmpty() || selectedCart == null) {
        %>
            <div class="empty-state">
                <div style="font-size:3rem;margin-bottom:10px;">🛒</div>
                <h3>Your cart is empty!</h3>
                <p>Your cart is waiting for delicious food!</p>
                <br>
                <a href="restaurants" class="add-cart-btn" style="text-decoration:none;display:inline-block;">Continue Shopping</a>
            </div>
        <%
            } else {
        %>
            <!-- Restaurant Cart Switcher -->
            <div class="cart-tabs">
                <% for (Cart c : activeCarts) { %>
                    <a href="cart?restaurantId=<%= c.getRestaurantId() %>"
                       class="cart-tab <%= (c.getRestaurantId() == selectedCart.getRestaurantId()) ? "active" : "" %>">
                        <%= c.getRestaurantName() %>
                    </a>
                <% } %>
            </div>

            <div class="cart-layout">
                <!-- Left Column: Restaurant & Items -->
                <div class="cart-box">
                    <div class="cart-box-header">
                        <div>
                            <h3><%= selectedCart.getRestaurantName() %></h3>
                            <a href="menu?restaurantId=<%= selectedCart.getRestaurantId() %>" class="section-subtitle">+ Add more items from this restaurant</a>
                        </div>
                        <form action="cart" method="post">
                            <input type="hidden" name="action" value="clear">
                            <input type="hidden" name="cartId" value="<%= selectedCart.getCartId() %>">
                            <button type="submit" class="clear-filter-btn">Clear Cart</button>
                        </form>
                    </div>

                    <div class="cart-items-list">
                        <% for (CartItem item : cartItems) { %>
                            <div class="cart-item-row">
                                <img src="<%= item.getImageUrl() %>" alt="<%= item.getItemName() %>" class="cart-item-img" style="width:64px;height:64px;object-fit:cover;border-radius:10px;flex-shrink:0;">
                                <div class="cart-item-info">
                                    <h4><%= item.getItemName() %></h4>
                                    <span class="section-subtitle">&#8377;<%= item.getUnitPrice() %> each</span>
                                </div>
                                <div class="qty-pill">
                                    <form action="cart" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="restaurantId" value="<%= selectedCart.getRestaurantId() %>">
                                        <input type="hidden" name="cartItemId" value="<%= item.getCartItemId() %>">
                                        <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                                        <button type="submit" class="qty-pill-btn">-</button>
                                    </form>
                                    <span class="qty-pill-val"><%= item.getQuantity() %></span>
                                    <form action="cart" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="restaurantId" value="<%= selectedCart.getRestaurantId() %>">
                                        <input type="hidden" name="cartItemId" value="<%= item.getCartItemId() %>">
                                        <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                                        <button type="submit" class="qty-pill-btn">+</button>
                                    </form>
                                </div>
                                <div class="cart-item-subtotal">&#8377;<%= item.getSubtotal() %></div>
                                <form action="cart" method="post">
                                    <input type="hidden" name="action" value="remove">
                                    <input type="hidden" name="restaurantId" value="<%= selectedCart.getRestaurantId() %>">
                                    <input type="hidden" name="cartItemId" value="<%= item.getCartItemId() %>">
                                    <button type="submit" class="remove-btn" title="Remove item">Remove</button>
                                </form>
                            </div>
                        <% } %>
                    </div>
                </div>

                <!-- Right Column: Sticky Bill Details -->
                <aside class="bill-card">
                    <h3>Bill Details</h3>
                    <div class="bill-row">
                        <span>Item Total</span>
                        <span>&#8377;<%= cartTotal %></span>
                    </div>
                    <div class="bill-row">
                        <span>Delivery Partner Fee</span>
                        <span>&#8377;<%= deliveryCharge %></span>
                    </div>
                    <div class="bill-row">
                        <span>Platform Fee</span>
                        <span>&#8377;<%= platformFee %></span>
                    </div>
                    <div class="bill-row bill-discount">
                        <span>Discount</span>
                        <span>-&#8377;<%= discount %></span>
                    </div>
                    <div class="bill-total">
                        <span>TO PAY</span>
                        <strong>&#8377;<%= grandTotal %></strong>
                    </div>

                    <form action="checkout" method="get" style="margin-top:16px;">
                        <input type="hidden" name="cartId" value="<%= selectedCart.getCartId() %>">
                        <div style="margin-bottom:12px;">
                            <div style="font-weight:700;font-size:0.92rem;margin-bottom:8px;color:var(--text);">Select Payment Method</div>
                            <label style="display:flex;align-items:center;gap:8px;padding:6px 0;cursor:pointer;font-size:0.9rem;">
                                <input type="radio" name="paymentMethod" value="Google Pay" checked> Google Pay
                            </label>
                            <label style="display:flex;align-items:center;gap:8px;padding:6px 0;cursor:pointer;font-size:0.9rem;">
                                <input type="radio" name="paymentMethod" value="PhonePe"> PhonePe
                            </label>
                            <label style="display:flex;align-items:center;gap:8px;padding:6px 0;cursor:pointer;font-size:0.9rem;">
                                <input type="radio" name="paymentMethod" value="BHIM / UPI"> BHIM / UPI
                            </label>
                            <label style="display:flex;align-items:center;gap:8px;padding:6px 0;cursor:pointer;font-size:0.9rem;">
                                <input type="radio" name="paymentMethod" value="Cash on Delivery"> Cash on Delivery
                            </label>
                        </div>
                        <button type="submit" class="checkout-cta" style="border:none;cursor:pointer;">
                            Proceed to Checkout &rarr;
                        </button>
                    </form>
                    <a href="restaurants" class="continue-link">Continue Shopping</a>
                </aside>
            </div>
        <%
            }
        %>
    </div>
</main>

<footer class="footer">
    <div class="container">
        <p>&copy; 2026 Cravings – Dindigul Food Delivery Web Application.</p>
    </div>
</footer>

</body>
</html>
