<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logged Out – Cravings Dindigul</title>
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
        </ul>
    </div>
</nav>

<main class="section">
    <div class="container" style="max-width:480px;">
        <div class="cart-box" style="text-align:center;padding:36px 24px;">
            <div style="font-size:3rem;margin-bottom:10px;">👋</div>
            <h2 style="margin-bottom:8px;">You have been logged out</h2>
            <p class="section-subtitle" style="margin-bottom:20px;">Thank you for using Cravings Dindigul.</p>
            <div style="display:flex;gap:12px;">
                <a href="login" class="checkout-cta" style="background:var(--primary);text-decoration:none;flex:1;">Login Again</a>
                <a href="restaurants" class="checkout-cta" style="background:var(--text);text-decoration:none;flex:1;">Home</a>
            </div>
        </div>
    </div>
</main>

</body>
</html>
