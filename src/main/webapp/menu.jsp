<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Restaurant" %>
<%@ page import="model.MenuCategory" %>
<%@ page import="model.MenuItem" %>
<%@ page import="model.CartItem" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu – Cravings Dindigul</title>
    <link rel="stylesheet" href="css/style.css?v=4">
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
            <li><a href="cart">Cart</a></li>
            <li><a href="profile">Profile</a></li>
        </ul>
    </div>
</nav>

<%
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    @SuppressWarnings("unchecked")
    List<MenuCategory> categories = (List<MenuCategory>) request.getAttribute("categories");
    @SuppressWarnings("unchecked")
    List<MenuItem> menuItems = (List<MenuItem>) request.getAttribute("menuItems");
    @SuppressWarnings("unchecked")
    Map<Integer, CartItem> cartItemMap = (Map<Integer, CartItem>) request.getAttribute("cartItemMap");
%>

<header class="menu-hero">
    <div class="container menu-hero-inner">
        <img src="<%= restaurant.getImageUrl() %>"
             alt="<%= restaurant.getName() %>"
             class="menu-hero-img"
             onerror="this.onerror=null;this.src='images/logo/cravings-logo.svg';">
        <div class="menu-hero-info">
            <a href="restaurants" class="back-link">&larr; Back to Dindigul Restaurants</a>
            <h1><%= restaurant.getName() %></h1>
            <p class="menu-cuisine"><%= restaurant.getCuisineType() %></p>
            <p class="menu-address">📍 <%= restaurant.getAddress() %></p>
            <div class="menu-badges">
                <span class="rating-pill"><%= restaurant.getRating() != null ? restaurant.getRating() + " ★" : "N/A" %></span>
                <span class="meta-pill">⏱ <%= restaurant.getDeliveryTime() %></span>
                <span class="meta-pill"><%= restaurant.isActive() ? "Delivering Now" : "Closed" %></span>
            </div>
        </div>
    </div>
</header>

<main class="section">
    <div class="container">
        <%
            if (menuItems == null || menuItems.isEmpty()) {
        %>
            <div class="empty-state">
                <h3>Menu coming soon</h3>
                <p>No menu items have been added for <strong><%= restaurant.getName() %></strong> yet.</p>
            </div>
        <%
            } else if (categories != null && !categories.isEmpty()) {
                for (MenuCategory cat : categories) {
        %>
            <section class="menu-category-block">
                <div class="section-header">
                    <h2><%= cat.getCategoryName() %></h2>
                    <% if (cat.getDescription() != null) { %>
                        <span class="section-subtitle"><%= cat.getDescription() %></span>
                    <% } %>
                </div>
                <div class="menu-grid">
                    <%
                        for (MenuItem item : menuItems) {
                            if (item.getCategoryId() == cat.getCategoryId()) {
                                // Compute dynamic discount tag (e.g. 10%, 15%, 20%, 25% off)
                                int discountPct = 10 + ((item.getItemId() * 7 + restaurant.getRestaurantId() * 3) % 20);
                                java.math.BigDecimal originalPrice = item.getPrice().multiply(new java.math.BigDecimal("1." + (discountPct + 5))).setScale(0, java.math.RoundingMode.UP);
                    %>
                    <div class="menu-item-card">
                        <div class="menu-item-img-wrap">
                            <img src="<%= item.getImageUrl() %>"
                                 alt="<%= item.getItemName() %>"
                                 loading="lazy"
                                 onerror="this.onerror=null;this.src='images/logo/cravings-logo.svg';">
                            <span class="discount-badge"><%= discountPct %>% OFF</span>
                        </div>
                        <div class="menu-item-body">
                            <div class="card-top">
                                <h3><%= item.getItemName() %></h3>
                                <div class="price-container">
                                    <span class="price-original">&#8377;<%= originalPrice %></span>
                                    <span class="price-tag">&#8377;<%= item.getPrice() %></span>
                                </div>
                            </div>
                            <p class="menu-item-desc"><%= item.getDescription() != null ? item.getDescription() : "" %></p>
                            <div class="menu-item-footer">
                                <span class="avail-badge <%= item.isAvailable() ? "avail-yes" : "avail-no" %>">
                                    <%= item.isAvailable() ? "Available" : "Unavailable" %>
                                </span>
                                <%
                                    CartItem existingCi = (cartItemMap != null) ? cartItemMap.get(item.getItemId()) : null;
                                    if (existingCi == null) {
                                %>
                                <form action="cart" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="returnTo" value="menu">
                                    <input type="hidden" name="restaurantId" value="<%= restaurant.getRestaurantId() %>">
                                    <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                                    <button type="submit" class="add-cart-btn" <%= item.isAvailable() ? "" : "disabled" %>>
                                        Add to Cart
                                    </button>
                                </form>
                                <%
                                    } else {
                                %>
                                <div class="qty-pill">
                                    <form action="cart" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="returnTo" value="menu">
                                        <input type="hidden" name="restaurantId" value="<%= restaurant.getRestaurantId() %>">
                                        <input type="hidden" name="cartItemId" value="<%= existingCi.getCartItemId() %>">
                                        <input type="hidden" name="quantity" value="<%= existingCi.getQuantity() - 1 %>">
                                        <button type="submit" class="qty-pill-btn">-</button>
                                    </form>
                                    <span class="qty-pill-val"><%= existingCi.getQuantity() %></span>
                                    <form action="cart" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="returnTo" value="menu">
                                        <input type="hidden" name="restaurantId" value="<%= restaurant.getRestaurantId() %>">
                                        <input type="hidden" name="cartItemId" value="<%= existingCi.getCartItemId() %>">
                                        <input type="hidden" name="quantity" value="<%= existingCi.getQuantity() + 1 %>">
                                        <button type="submit" class="qty-pill-btn">+</button>
                                    </form>
                                </div>
                                <%
                                    }
                                %>
                            </div>
                        </div>
                    </div>
                    <%
                            }
                        }
                    %>
                </div>
            </section>
        <%
                }
            }
        %>
    </div>
</main>

<footer class="footer">
    <div class="container">
        <p>&copy; 2026 Cravings – Dindigul Food Delivery Web Application.</p>
    </div>
</footer>

<script>
document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".menu-item-footer").forEach(function (footer) {
        footer.addEventListener("submit", function (e) {
            e.preventDefault();
            const form = e.target;
            const formData = new URLSearchParams(new FormData(form));
            fetch("cart", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: formData.toString()
            }).then(function (res) {
                if (res.ok) {
                    // Refresh just this item's footer from the server response
                    return fetch(window.location.href).then(r => r.text()).then(html => {
                        const doc = new DOMParser().parseFromString(html, "text/html");
                        const allFooters = document.querySelectorAll(".menu-item-footer");
                        const newFooters = doc.querySelectorAll(".menu-item-footer");
                        const idx = Array.from(allFooters).indexOf(footer);
                        if (idx !== -1 && newFooters[idx]) {
                            footer.innerHTML = newFooters[idx].innerHTML;
                        }
                    });
                }
            });
        });
    });
});
</script>

</body>
</html>
