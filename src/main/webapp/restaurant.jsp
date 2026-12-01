<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Restaurant" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cravings – Dindigul Food Delivery</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <div class="container nav-inner">
        <a href="restaurants" class="brand-link">
            <img src="images/logo/cravings-logo.svg" alt="Cravings Logo" height="40">
        </a>

        <form action="restaurants" method="get" class="nav-search">
            <span class="search-icon">🔍</span>
            <input type="text" id="restaurantSearch" name="q"
                   value="<%= request.getAttribute("searchQuery") != null ? request.getAttribute("searchQuery") : "" %>"
                   placeholder="Search restaurants, cuisines, or menu items...">
            <button type="submit" style="background:var(--primary);color:#fff;border:none;padding:5px 10px;border-radius:6px;font-weight:700;cursor:pointer;">Go</button>
        </form>

        <ul class="nav-links">
            <li><a href="restaurants" class="active">Home</a></li>
            <li><a href="login">Login</a></li>
            <li><a href="signup">Sign Up</a></li>
            <li><a href="cart">Cart</a></li>
            <li><a href="profile">Profile</a></li>
        </ul>
    </div>
</nav>

<main class="section">
    <div class="container">

        <!-- 1. Food Categories – Circular Image Section -->
        <section class="dish-strip-section">
            <div class="section-header">
                <h2>What's on your mind?</h2>
                <button type="button" class="clear-filter-btn" id="clearDishFilter" style="display:none;">Show All</button>
            </div>
            <div class="dish-strip">
                <button type="button" class="dish-circle-card" data-filter="idli">
                    <img src="https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=300&q=80" alt="Idli" loading="lazy">
                    <span>Idli</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="fried rice">
                    <img src="https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=300&q=80" alt="Fried Rice" loading="lazy">
                    <span>Fried Rice</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="noodles">
                    <img src="https://images.unsplash.com/photo-1585032226651-759b368d7246?auto=format&fit=crop&w=300&q=80" alt="Noodles" loading="lazy">
                    <span>Noodles</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="meals">
                    <img src="https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=300&q=80" alt="South Indian Meals" loading="lazy">
                    <span>South Indian Meals</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="chinese">
                    <img src="https://images.unsplash.com/photo-1525755662778-989d0524087e?auto=format&fit=crop&w=300&q=80" alt="Chinese Food" loading="lazy">
                    <span>Chinese Food</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="shawarma">
                    <img src="https://images.unsplash.com/photo-1529006557810-274b9b2fc783?auto=format&fit=crop&w=300&q=80" alt="Shawarma" loading="lazy">
                    <span>Shawarma</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="snacks">
                    <img src="https://images.unsplash.com/photo-1601050690117-94f5f6fa8bd7?auto=format&fit=crop&w=300&q=80" alt="Snacks" loading="lazy">
                    <span>Snacks</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="desserts">
                    <img src="https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=300&q=80" alt="Desserts" loading="lazy">
                    <span>Desserts</span>
                </button>
                <button type="button" class="dish-circle-card" data-filter="beverages">
                    <img src="https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=300&q=80" alt="Beverages" loading="lazy">
                    <span>Beverages</span>
                </button>
            </div>
        </section>

        <!-- 2. Restaurant Listing Heading -->
        <div class="section-header">
            <h2><%= request.getAttribute("searchQuery") != null ? "Restaurants serving \"" + request.getAttribute("searchQuery") + "\"" : "Restaurants Near You" %></h2>
            <% if (request.getAttribute("searchQuery") != null) { %>
                <a href="restaurants" class="clear-filter-btn" style="text-decoration:none;">Show All Restaurants</a>
            <% } else { %>
                <span class="section-subtitle">Dindigul, Tamil Nadu &bull; Click any restaurant to view its menu</span>
            <% } %>
        </div>

        <!-- 3. Restaurant Grid -->
        <%
            @SuppressWarnings("unchecked")
            List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
            if (allRestaurants == null || allRestaurants.isEmpty()) {
        %>
            <div class="empty-state">
                <h3>No restaurants found</h3>
                <p>Please ensure the <code>online_food_delivery_app</code> database is running and populated.</p>
            </div>
        <%
            } else {
        %>
            <div class="restaurant-grid" id="restaurantGrid">
                <%
                    for (Restaurant r : allRestaurants) {
                        String cLower = r.getCuisineType() != null ? r.getCuisineType().toLowerCase() : "";
                        StringBuilder dishes = new StringBuilder(cLower);
                        if (cLower.contains("veg") || cLower.contains("tiffin")) {
                            dishes.append(" idli meals snacks desserts beverages");
                        }
                        if (cLower.contains("biryani") || cLower.contains("chinese") || cLower.contains("multicuisine")) {
                            dishes.append(" fried rice noodles chinese beverages desserts");
                        }
                        if (cLower.contains("fast food") || cLower.contains("pizza") || cLower.contains("burger") || cLower.contains("cafe") || cLower.contains("grill") || cLower.contains("shawarma")) {
                            dishes.append(" snacks desserts beverages fried rice noodles shawarma italian");
                        }
                %>
                <a href="menu?restaurantId=<%= r.getRestaurantId() %>"
                   class="restaurant-card"
                   data-name="<%= r.getName() %>"
                   data-cuisine="<%= dishes.toString() %>"
                   data-address="<%= r.getAddress() %>">
                    <div class="card-image-wrap">
                        <img src="<%= r.getImageUrl() %>"
                             alt="<%= r.getName() %>"
                             loading="lazy"
                             onerror="this.onerror=null;this.src='images/logo/cravings-logo.svg';">
                        <span class="status-badge <%= r.isActive() ? "status-open" : "status-closed" %>">
                            <%= r.isActive() ? "Delivering Now" : "Closed" %>
                        </span>
                    </div>
                    <div class="card-body">
                        <div class="card-top">
                            <h3 class="card-title"><%= r.getName() %></h3>
                            <% if (r.getRating() != null) { %>
                                <span class="rating-pill"><%= r.getRating() %> ★</span>
                            <% } else { %>
                                <span class="rating-pill rating-unverified">N/A</span>
                            <% } %>
                        </div>
                        <p class="card-cuisine"><%= r.getCuisineType() %></p>
                        <div class="card-meta">
                            <span>⏱ <%= r.getDeliveryTime() %></span>
                            <span>&#8377;<%= 100 + ((r.getRestaurantId() * 35) % 250) %> for two (Est.)</span>
                        </div>
                        <p class="card-address">📍 <%= r.getAddress() %></p>
                    </div>
                </a>
                <%
                    }
                %>
            </div>
        <%
            }
        %>
    </div>
</main>

<footer class="footer">
    <div class="container footer-grid">
        <div>
            <h4>Cravings – Dindigul</h4>
            <p>Delivering authentic Dindigul biryanis, South Indian tiffins, and local favorites straight to your doorstep.</p>
        </div>
        <div>
            <h4>Useful Links</h4>
            <ul>
                <li><a href="restaurants">Home</a></li>
                <li><a href="#login">Login</a></li>
                <li><a href="#signup">Sign Up</a></li>
                <li><a href="#cart">Cart</a></li>
            </ul>
        </div>
        <div>
            <h4>Contact</h4>
            <p>Dindigul, Tamil Nadu 624001</p>
            <p>support@cravingsdindigul.in</p>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; 2026 Cravings – Dindigul Food Delivery Web Application. Built with Java Servlets, JSP, JDBC &amp; MySQL.</p>
    </div>
</footer>

<script src="js/script.js"></script>
<% if (request.getAttribute("searchQuery") != null) { %>
<script>
    if (window.history && window.history.replaceState) {
        window.history.replaceState(null, "", "restaurants");
    }
</script>
<% } %>
</body>
</html>
