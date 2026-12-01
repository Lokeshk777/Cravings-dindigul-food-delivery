Here is a ready-to-paste `README.md` for your GitHub repository:

```markdown
# Cravings – Dindigul Food Delivery Web Application

**Cravings** is a full-stack, database-driven food delivery web application built specifically for **Dindigul, Tamil Nadu, India**, using **Java Servlets, JSP, JDBC, DAO Design Pattern, MySQL, and Apache Tomcat**.

---

## Features

- **Dindigul Restaurant Discovery:** Dynamically loads 20 researched Dindigul restaurants from MySQL with ratings, cuisines, delivery times, and addresses.
- **Circular Food Categories & Menu-Aware Search:** Filter restaurants by dish category or search by restaurant name, cuisine, or specific menu item.
- **Restaurant-Specific Menus:** Each restaurant displays its own categorized menu items with real food photography, dynamic pricing, and discount badges.
- **Swiggy/Zomato-Style Cart:**
  - AJAX-powered `Add to Cart` and `+` / `-` quantity steppers without page reloads.
  - Separate carts maintained per restaurant.
  - Server-side price, delivery fee, platform fee, and discount calculation.
  - Payment method selection (Google Pay, PhonePe, BHIM / UPI, Cash on Delivery).
- **Authentication & Checkout:**
  - Login & Sign Up (`/login`, `/signup`) with session-based checkout protection.
  - Delivery address form (house/flat no., street, landmark, city, pincode).
  - Transactional order placement (`orders`, `order_items`, `payments`) in MySQL.
- **Profile, Logout & Order History:** View user profile (`/profile`), itemized order history (`/orders`), and logout (`/logout`).

---

## Tech Stack

- **Backend:** Java, Java Servlets, JSP, JDBC, DAO Pattern, POJOs
- **Database:** MySQL (`online_food_delivery_app`) + MySQL Connector/J
- **Frontend:** HTML5, CSS3, JavaScript
- **Server:** Apache Tomcat 9.0

---

## Setup Instructions

1. **Database Setup:**
   - Open MySQL Workbench and run the SQL scripts in `database/` (`cravings_database.sql`, `milestone2_menu.sql`, `milestone3_cart.sql`, `milestone4_5_auth_orders.sql`, `populate_all_50_menus.sql`).
   - Update database credentials in `src/main/java/util/DBConnection.java` if needed.
2. **Deploy on Apache Tomcat 9.0:**
   - Import the project into Eclipse as a **Dynamic Web Project** (Dynamic Web Module 4.0).
   - Ensure `mysql-connector-j-8.3.0.jar` is in `src/main/webapp/WEB-INF/lib/`.
   - Run on **Tomcat v9.0 Server** and open `http://localhost:8080/restaurants`.
```
