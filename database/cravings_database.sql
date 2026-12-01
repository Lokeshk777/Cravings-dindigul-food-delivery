-- ============================================================
-- Cravings - Dindigul Food Delivery Web Application
-- Database: online_food_delivery_app
-- Milestone 1: Restaurant Listing System
-- ============================================================

CREATE DATABASE IF NOT EXISTS online_food_delivery_app;
USE online_food_delivery_app;

-- Drop table if re-running Milestone 1 setup cleanly
DROP TABLE IF EXISTS restaurants;

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    cuisine_type VARCHAR(150) NOT NULL,
    delivery_time VARCHAR(50) NOT NULL,
    address VARCHAR(255) NOT NULL,
    admin_user_id INT NULL,
    rating DECIMAL(2,1) DEFAULT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    image_url VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_restaurants_active (is_active),
    INDEX idx_restaurants_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- Researched Dindigul Restaurants
-- Note: Delivery times are marked as estimates where not
-- uniformly published. Ratings marked NULL where unverified.
-- ============================================================

INSERT INTO restaurants (name, cuisine_type, delivery_time, address, admin_user_id, rating, is_active, image_url) VALUES
('Dindigul Thalappakatti Restaurant', 'South Indian, Dindigul Biryani, Mutton & Chicken Gravies', '30-40 mins (Est.)', 'East Car Street, Near Mani Koondu, Dindigul Bazaar, Dindigul 624001', NULL, 4.1, 1, 'images/restaurants/thalappakatti.svg'),
('Ponram MultiCuisine Restaurant', 'Chettinad, South Indian, Biryani, North Indian, Chinese', '35-45 mins (Est.)', 'Salai Road, Spencer Compound, Opp. Canara Bank, Dindigul 624001', NULL, 4.3, 1, 'images/restaurants/ponram.svg'),
('Dindigul Venu Biriyani', 'South Indian, Traditional Non-Veg, Biryani', '30-40 mins (Est.)', 'South Car Street, Angunagar, Dindigul 624001', NULL, 4.0, 1, 'images/restaurants/venu_biriyani.svg'),
('Siva Biryani Hotel', 'Traditional Dindigul Non-Vegetarian, Biryani', '25-35 mins (Est.)', '34, South Car Street, Begambur, Dindigul 624001', NULL, 4.2, 1, 'images/restaurants/siva_biryani.svg'),
('Sri Hari Bhavan', 'South Indian Vegetarian, Tiffin, Meals', '25-35 mins (Est.)', 'Near Central Bus Stand Vicinity, Dindigul 624001', NULL, 4.3, 1, 'images/restaurants/sri_hari_bhavan.svg'),
('Meenakshi Bhavan', 'South Indian Vegetarian, Tiffin, Filter Coffee', '25-35 mins (Est.)', 'Spencer Compound / AMC Road, Dindigul 624001', NULL, 4.1, 1, 'images/restaurants/meenakshi_bhavan.svg'),
('Sree Baalaaji Bhavan', 'South Indian, North Indian, Vegetarian', '25-35 mins (Est.)', 'Spencers Compound, Near Bus Stand, Dindigul Ho, Dindigul 624001', NULL, 4.1, 1, 'images/restaurants/sree_baalaaji_bhavan.svg'),
('KFC (Dindigul)', 'Fast Food, Fried Chicken, Burgers', '30-40 mins (Est.)', 'Near Bypass Junction, Thomaiyar Puram, Dindigul 624001', NULL, NULL, 1, 'images/restaurants/kfc_dindigul.svg'),
('Meat and Eat', 'Fast Food, Crispy Chicken Burgers, Wraps', '25-35 mins (Est.)', 'Dindigul Locality, Dindigul 624001', NULL, NULL, 1, 'images/restaurants/meat_and_eat.svg'),
('Cornerstone Pizza And Burger', 'Pizza, Burgers, American Fast Food', '30-40 mins (Est.)', 'AMC Road, Dindigul 624001', NULL, NULL, 1, 'images/restaurants/cornerstone.svg'),
('Lantern Cafe & Grill', 'Cafe, North Indian, Italian-inspired Fast Food', '35-45 mins (Est.)', 'Dindigul Locality, Dindigul 624001', NULL, NULL, 1, 'images/restaurants/lantern_cafe.svg');
