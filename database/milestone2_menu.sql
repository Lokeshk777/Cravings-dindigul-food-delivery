-- ============================================================
-- Cravings - Milestone 2: Restaurant-Specific Menu System
-- Database: online_food_delivery_app
-- ============================================================

USE online_food_delivery_app;

DROP TABLE IF EXISTS menu_items;
DROP TABLE IF EXISTS menu_categories;

CREATE TABLE menu_categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255) DEFAULT NULL,
    CONSTRAINT fk_menu_cat_restaurant
        FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
        ON DELETE CASCADE,
    INDEX idx_menu_cat_rest (restaurant_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    category_id INT NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    description VARCHAR(255) DEFAULT NULL,
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    is_available TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_menu_item_restaurant
        FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_menu_item_category
        FOREIGN KEY (category_id) REFERENCES menu_categories(category_id)
        ON DELETE CASCADE,
    INDEX idx_menu_item_rest (restaurant_id),
    INDEX idx_menu_item_cat (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- Categories & Items for Restaurant 1: Dindigul Thalappakatti
-- ============================================================
INSERT INTO menu_categories (restaurant_id, category_name, description) VALUES
(1, 'Biryani', 'Signature Seeraga Samba Biryanis'),
(1, 'Starters', 'Traditional Dindigul Non-Veg Starters');

INSERT INTO menu_items (restaurant_id, category_id, item_name, description, price, image_url, is_available) VALUES
(1, 1, 'Thalappakatti Mutton Biryani', 'Authentic Seeraga Samba rice cooked with tender mutton and secret spices.', 340.00, 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=600&q=80', 1),
(1, 1, 'Thalappakatti Chicken Biryani', 'Aromatic Seeraga Samba chicken biryani served with dalcha and raita.', 270.00, 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&w=600&q=80', 1),
(1, 2, 'Chicken 65 (Boneless)', 'Crispy, spicy deep-fried boneless chicken bites.', 220.00, 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?auto=format&fit=crop&w=600&q=80', 1),
(1, 2, 'Mutton Kola Urundai', 'Traditional spiced minced mutton meatballs.', 260.00, 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=600&q=80', 1);

-- ============================================================
-- Categories & Items for Restaurant 2: Ponram MultiCuisine
-- ============================================================
INSERT INTO menu_categories (restaurant_id, category_name, description) VALUES
(2, 'Biryani', 'Chettinad & Dindigul Biryanis'),
(2, 'Main Course', 'Chettinad Gravies & Parotta');

INSERT INTO menu_items (restaurant_id, category_id, item_name, description, price, image_url, is_available) VALUES
(2, 3, 'Ponram Special Mutton Biryani', 'Slow-cooked mutton biryani with aromatic spices.', 330.00, 'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?auto=format&fit=crop&w=600&q=80', 1),
(2, 4, 'Chettinad Chicken Masala', 'Rich, peppery Chettinad-style chicken gravy.', 240.00, 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=600&q=80', 1),
(2, 4, 'Bun Parotta (2 Pcs)', 'Flaky, layered Madurai-style bun parotta.', 80.00, 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=80', 1);

-- ============================================================
-- Categories & Items for Restaurant 3: Dindigul Venu Biriyani
-- ============================================================
INSERT INTO menu_categories (restaurant_id, category_name, description) VALUES
(3, 'Biryani', 'Traditional Dum Biryani'),
(3, 'Sides', 'Tawa Fry & Chukka');

INSERT INTO menu_items (restaurant_id, category_id, item_name, description, price, image_url, is_available) VALUES
(3, 5, 'Venu Mutton Dum Biryani', 'Classic Dindigul dum mutton biryani with dalcha.', 320.00, 'https://images.unsplash.com/photo-1642821373181-696a54913e93?auto=format&fit=crop&w=600&q=80', 1),
(3, 6, 'Mutton Chukka', 'Tawa-fried tender mutton tossed with pepper and shallots.', 280.00, 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80', 1);

-- ============================================================
-- Categories & Items for Restaurant 5: Sri Hari Bhavan (Pure Veg)
-- ============================================================
INSERT INTO menu_categories (restaurant_id, category_name, description) VALUES
(5, 'Dosa', 'Crispy South Indian Dosas'),
(5, 'Tiffin & Meals', 'Idli, Pongal & Filter Coffee');

INSERT INTO menu_items (restaurant_id, category_id, item_name, description, price, image_url, is_available) VALUES
(5, 7, 'Ghee Roast Dosa', 'Golden crispy dosa roasted in pure ghee, served with sambar & chutneys.', 110.00, 'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=600&q=80', 1),
(5, 8, 'Mini Idli Sambar (14 Pcs)', 'Steamed mini idlis soaked in hot, flavorful sambar.', 85.00, 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=600&q=80', 1),
(5, 8, 'South Indian Filter Coffee', 'Authentic brass-dabarah degree filter coffee.', 40.00, 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=600&q=80', 1);

-- ============================================================
-- Categories & Items for Restaurant 8: KFC (Dindigul)
-- ============================================================
INSERT INTO menu_categories (restaurant_id, category_name, description) VALUES
(8, 'Fried Chicken', 'Crispy Signature Chicken'),
(8, 'Burgers', 'Zinger & Classic Burgers');

INSERT INTO menu_items (restaurant_id, category_id, item_name, description, price, image_url, is_available) VALUES
(8, 9, 'Hot & Crispy Chicken (4 Pcs)', 'Signature crunchy fried chicken.', 399.00, 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?auto=format&fit=crop&w=600&q=80', 1),
(8, 10, 'Classic Zinger Burger', 'Crispy chicken fillet with lettuce and mayo in a sesame bun.', 199.00, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80', 1);

-- ============================================================
-- Categories & Items for Restaurant 10: Cornerstone Pizza & Burger
-- ============================================================
INSERT INTO menu_categories (restaurant_id, category_name, description) VALUES
(10, 'Pizza', 'Hand-Tossed Pizzas'),
(10, 'Burgers', 'Gourmet Burgers');

INSERT INTO menu_items (restaurant_id, category_id, item_name, description, price, image_url, is_available) VALUES
(10, 11, 'Margherita Classic Pizza', 'Fresh mozzarella, tomato basil sauce, and oregano.', 249.00, 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=600&q=80', 1),
(10, 11, 'Pepperoni Feast Pizza', 'Loaded with pepperoni and melted cheese.', 349.00, 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=600&q=80', 1),
(10, 12, 'Double Cheese Burger', 'Juicy patty with double cheddar cheese.', 179.00, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80', 1);
