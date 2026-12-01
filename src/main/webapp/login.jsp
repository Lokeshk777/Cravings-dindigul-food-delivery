<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login – Cravings Dindigul</title>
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
            <li><a href="login" class="active">Login</a></li>
            <li><a href="signup">Sign Up</a></li>
            <li><a href="cart">Cart</a></li>
        </ul>
    </div>
</nav>

<main class="section">
    <div class="container" style="max-width:460px;">
        <div class="cart-box">
            <h2 style="margin-bottom:8px;">Login to Cravings</h2>
            <p class="section-subtitle" style="margin-bottom:18px;">Please log in to proceed to checkout and place your order.</p>

            <% if (request.getAttribute("error") != null) { %>
                <div style="background:#fdecec;color:#b42318;padding:10px 14px;border-radius:8px;margin-bottom:14px;font-weight:600;">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="login" method="post" style="display:flex;flex-direction:column;gap:14px;">
                <input type="hidden" name="redirect" value="<%= request.getParameter("redirect") != null ? request.getParameter("redirect") : "" %>">
                <input type="hidden" name="cartId" value="<%= request.getParameter("cartId") != null ? request.getParameter("cartId") : "" %>">
                <input type="hidden" name="paymentMethod" value="<%= request.getParameter("paymentMethod") != null ? request.getParameter("paymentMethod") : "" %>">

                <div>
                    <label style="font-weight:600;font-size:0.9rem;">Email Address</label>
                    <input type="email" name="email" required placeholder="foodie@cravings.in"
                           style="width:100%;padding:10px 12px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                </div>
                <div>
                    <label style="font-weight:600;font-size:0.9rem;">Password</label>
                    <input type="password" name="password" required placeholder="Enter your password"
                           style="width:100%;padding:10px 12px;border:1px solid var(--border);border-radius:8px;margin-top:4px;">
                </div>
                <button type="submit" class="checkout-cta" style="border:none;cursor:pointer;background:var(--primary);">
                    Login &amp; Continue
                </button>
            </form>

            <p style="margin-top:16px;text-align:center;font-size:0.92rem;">
                New to Cravings?
                <a href="signup?redirect=<%= request.getParameter("redirect") != null ? request.getParameter("redirect") : "" %>&cartId=<%= request.getParameter("cartId") != null ? request.getParameter("cartId") : "" %>"
                   style="color:var(--primary);font-weight:700;">Create an Account</a>
            </p>
        </div>
    </div>
</main>

</body>
</html>
