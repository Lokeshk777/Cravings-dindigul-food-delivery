-- ============================================================
-- Add 9 more researched Dindigul restaurants with real,
-- dish-specific food photography URLs (Total: 20 restaurants)
-- ============================================================

USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

INSERT INTO restaurants (name, cuisine_type, delivery_time, address, admin_user_id, rating, is_active, image_url) VALUES
('Soundar Biriyani Hotel', 'Traditional Dindigul Non-Veg, Mutton Biryani, Boti Fry', '25-35 mins (Est.)', 'Dindigul Bazaar Locality, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1631515243349-e0cb75fb8d3a?auto=format&fit=crop&w=800&q=80'),
('Adyar Ananda Bhavan (A2B)', 'South Indian Vegetarian, Sweets, North Indian', '25-35 mins (Est.)', 'Dindigul Main Road, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=800&q=80'),
('Hotel Gowri Krishna', 'Pure Vegetarian, South & North Indian Meals', '25-35 mins (Est.)', 'Central Dindigul, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=800&q=80'),
('Arupadai Pure Veg Restaurant', 'South Indian Vegetarian, Curries & Tiffins', '30-40 mins (Est.)', 'Dindigul Locality, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1610192244261-3f33de3f55e4?auto=format&fit=crop&w=800&q=80'),
('Domino''s Pizza', 'Pizza, Garlic Bread, Stuffed Crusts', '25-35 mins (Est.)', 'Dindigul Town, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=800&q=80'),
('Foodie Fantasy', 'Fast Food, Sandwiches, Pizzas, Beverages', '30-40 mins (Est.)', 'Dindigul Locality, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=800&q=80'),
('Greenland Bakes And Grills', 'Grilled Chicken, Barbecue, Rolls, Shakes', '30-40 mins (Est.)', 'Dindigul Locality, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=800&q=80'),
('Shawarma Hut', 'Chicken Shawarma Rolls, Momos, French Fries', '20-30 mins (Est.)', 'Dindigul Locality, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?auto=format&fit=crop&w=800&q=80'),
('Grillland', 'Barbecue, Tandoori, Grilled Platters', '30-40 mins (Est.)', 'Dindigul Locality, Dindigul 624001', NULL, NULL, 1, 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=800&q=80');

INSERT INTO restaurant_images (restaurant_id, image_url)
SELECT restaurant_id, image_url FROM restaurants
WHERE restaurant_id > 11;
