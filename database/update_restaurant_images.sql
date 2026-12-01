-- ============================================================
-- Update: Create restaurant_images table and assign distinct
-- real food image URLs to all 11 Dindigul restaurants.
-- ============================================================

USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

CREATE TABLE IF NOT EXISTS restaurant_images (
    image_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_restaurant_images_restaurant
        FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

TRUNCATE TABLE restaurant_images;

INSERT INTO restaurant_images (restaurant_id, image_url) VALUES
(1,  'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=800&q=80'), -- Dindigul Thalappakatti (Biryani)
(2,  'https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&w=800&q=80'), -- Ponram MultiCuisine (Biryani & Curries)
(3,  'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?auto=format&fit=crop&w=800&q=80'), -- Dindigul Venu Biriyani (Mutton Dum Biryani)
(4,  'https://images.unsplash.com/photo-1642821373181-696a54913e93?auto=format&fit=crop&w=800&q=80'), -- Siva Biryani Hotel (Traditional Biryani)
(5,  'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=800&q=80'), -- Sri Hari Bhavan (South Indian Dosa)
(6,  'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=800&q=80'), -- Meenakshi Bhavan (Idli & Sambar)
(7,  'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=800&q=80'), -- Sree Baalaaji Bhavan (South Indian Thali)
(8,  'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?auto=format&fit=crop&w=800&q=80'), -- KFC Dindigul (Fried Chicken)
(9,  'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80'), -- Meat and Eat (Burger)
(10, 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=800&q=80'), -- Cornerstone Pizza And Burger (Pizza)
(11, 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=800&q=80'); -- Lantern Cafe & Grill (Cafe)

UPDATE restaurants r
JOIN restaurant_images ri ON r.restaurant_id = ri.restaurant_id
SET r.image_url = ri.image_url;
