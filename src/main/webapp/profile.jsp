<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile – Cravings Dindigul</title>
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
            <li><a href="orders">Orders</a></li>
            <li><a href="profile" class="active">Profile</a></li>
        </ul>
    </div>
</nav>

<%
    User user = (User) session.getAttribute("loggedInUser");
%>

<main class="section">
    <div class="container" style="max-width:540px;">
        <div class="cart-box">
            <h2 style="margin-bottom:14px;">My Profile</h2>
            <div class="bill-row"><span>Name</span><strong><%= user.getName() %></strong></div>
            <div class="bill-row"><span>Email</span><strong><%= user.getEmail() %></strong></div>
            <div class="bill-row"><span>Phone</span><strong><%= user.getPhone() %></strong></div>

            <div style="display:flex;gap:12px;margin-top:22px;flex-wrap:wrap;">
                <a href="orders" class="checkout-cta" style="background:var(--primary);text-decoration:none;flex:1;">
                    View Order History
                </a>
                <a href="logout" class="checkout-cta" style="background:#b42318;text-decoration:none;flex:1;">
                    Logout
                </a>
            </div>
        </div>
    </div>
</main>

</body>
</html>
