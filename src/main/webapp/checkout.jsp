<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="model.Cart" %>
<%@ page import="model.CartItem" %>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout – Cravings Dindigul</title>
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
            <li><a href="checkout" class="active">Checkout</a></li>
        </ul>
    </div>
</nav>

<%
    User user = (User) session.getAttribute("loggedInUser");
    Cart selectedCart = (Cart) request.getAttribute("selectedCart");
    @SuppressWarnings("unchecked")
    List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
    BigDecimal itemTotal = (BigDecimal) request.getAttribute("itemTotal");
    BigDecimal deliveryCharge = (BigDecimal) request.getAttribute("deliveryCharge");
    BigDecimal platformFee = (BigDecimal) request.getAttribute("platformFee");
    BigDecimal discount = (BigDecimal) request.getAttribute("discount");
    BigDecimal grandTotal = (BigDecimal) request.getAttribute("grandTotal");
    String paymentMethod = (String) request.getAttribute("paymentMethod");
%>

<main class="section">
    <div class="container">
        <div class="section-header">
            <h2>Delivery Address &amp; Order Summary</h2>
            <a href="cart?restaurantId=<%= selectedCart.getRestaurantId() %>" class="back-link">&larr; Back to Cart</a>
        </div>

        <form action="place-order" method="post" class="cart-layout">
            <input type="hidden" name="cartId" value="<%= selectedCart.getCartId() %>">
            <input type="hidden" name="restaurantId" value="<%= selectedCart.getRestaurantId() %>">

            <!-- Left Column: Delivery Address & Payment -->
            <div class="cart-box" style="display:flex;flex-direction:column;gap:16px;">
                <h3>1. Delivery Address (Dindigul)</h3>

                <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                    <div>
                        <label style="font-weight:600;font-size:0.88rem;">Full Name</label>
                        <input type="text" name="fullName" required value="<%= user != null ? user.getName() : "" %>"
                               style="width:100%;padding:10px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                    </div>
                    <div>
                        <label style="font-weight:600;font-size:0.88rem;">Phone Number</label>
                        <input type="tel" name="phone" required value="<%= user != null ? user.getPhone() : "" %>"
                               style="width:100%;padding:10px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                    </div>
                </div>

                <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                    <div>
                        <label style="font-weight:600;font-size:0.88rem;">House / Flat / Door No.</label>
                        <input type="text" name="houseNo" required placeholder="e.g., 14/2, 2nd Floor"
                               style="width:100%;padding:10px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                    </div>
                    <div>
                        <label style="font-weight:600;font-size:0.88rem;">Street / Area / Locality</label>
                        <input type="text" name="street" required placeholder="e.g., Spencer Compound, Salai Road"
                               style="width:100%;padding:10px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                    </div>
                </div>

                <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:12px;">
                    <div>
                        <label style="font-weight:600;font-size:0.88rem;">Landmark</label>
                        <input type="text" name="landmark" required placeholder="e.g., Near Mani Koondu"
                               style="width:100%;padding:10px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                    </div>
                    <div>
                        <label style="font-weight:600;font-size:0.88rem;">City</label>
                        <input type="text" name="city" required value="Dindigul"
                               style="width:100%;padding:10px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                    </div>
                    <div>
                        <label style="font-weight:600;font-size:0.88rem;">Pincode</label>
                        <input type="text" name="pincode" required value="624001" pattern="[0-9]{6}"
                               style="width:100%;padding:10px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                    </div>
                </div>

                <h3 style="margin-top:8px;">2. Payment Method</h3>
                <div style="display:flex;gap:16px;flex-wrap:wrap;">
                    <label><input type="radio" name="paymentMethod" value="Google Pay" <%= "Google Pay".equals(paymentMethod) ? "checked" : "" %>> Google Pay</label>
                    <label><input type="radio" name="paymentMethod" value="PhonePe" <%= "PhonePe".equals(paymentMethod) ? "checked" : "" %>> PhonePe</label>
                    <label><input type="radio" name="paymentMethod" value="BHIM / UPI" <%= "BHIM / UPI".equals(paymentMethod) ? "checked" : "" %>> BHIM / UPI</label>
                    <label><input type="radio" name="paymentMethod" value="Cash on Delivery" <%= "Cash on Delivery".equals(paymentMethod) ? "checked" : "" %>> Cash on Delivery</label>
                </div>
            </div>

            <!-- Right Column: Bill Summary -->
            <aside class="bill-card">
                <h3><%= selectedCart.getRestaurantName() %></h3>
                <div style="margin-bottom:12px;border-bottom:1px dashed var(--border);padding-bottom:10px;">
                    <% for (CartItem item : cartItems) { %>
                        <div class="bill-row">
                            <span><%= item.getItemName() %> &times; <%= item.getQuantity() %></span>
                            <span>&#8377;<%= item.getSubtotal() %></span>
                        </div>
                    <% } %>
                </div>
                <div class="bill-row">
                    <span>Item Total</span>
                    <span>&#8377;<%= itemTotal %></span>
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
                <button type="submit" class="checkout-cta" style="border:none;cursor:pointer;">
                    Place Order &rarr;
                </button>
            </aside>
        </form>
    </div>
</main>

</body>
</html>
