USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- 1. Biryani, Kuska & Pulao
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Biryani%' OR item_name LIKE '%Kuska%' OR item_name LIKE '%Pulao%';

-- 2. Mutton Chukka, Boti, Liver, Kola Urundai, Sukka, Marrow, Varuval, Brain (Authentic spiced roast meat)
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Chukka%' OR item_name LIKE '%Boti%' OR item_name LIKE '%Kola%' OR item_name LIKE '%Liver%' 
   OR item_name LIKE '%Varuval%' OR item_name LIKE '%Sukka%' OR item_name LIKE '%Brain%' OR item_name LIKE '%Marrow%'
   OR item_name LIKE '%Kudal%';

-- 3. Kebabs & Tikka (Authentic Charred Skewers)
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1599488615731-7e5c2823ff28?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Kebab%' OR item_name LIKE '%Tikka%';

-- 4. Tandoori Chicken & BBQ
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Tandoori%' OR item_name LIKE '%BBQ%';

-- 5. Chicken 65, Lollipop, Wings, Nuggets, Popcorn, Dragon Chicken, Chintamani, Pallipalayam
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%65%' OR item_name LIKE '%Lollipop%' OR item_name LIKE '%Wings%' OR item_name LIKE '%Popcorn%' 
   OR item_name LIKE '%Dragon%' OR item_name LIKE '%Chintamani%' OR item_name LIKE '%Pallipalayam%' OR item_name LIKE '%Crispy Chicken%';

-- 6. Dosa & Crepes (Kari Dosa, Masala Dosa, Ghee Roast)
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Dosa%' OR item_name LIKE '%Adai%' OR item_name LIKE '%Appam%';

-- 7. Idli & Idiyappam
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Idli%' OR item_name LIKE '%Idiyappam%';

-- 8. Parotta, Salna, Roti, Naan, Kulcha, Poori
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Parotta%' OR item_name LIKE '%Roti%' OR item_name LIKE '%Naan%' OR item_name LIKE '%Kulcha%' OR item_name LIKE '%Poori%';

-- 9. South Indian Meals, Thali, Pongal, Curd/Lemon/Tomato Rice
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Thali%' OR item_name LIKE '%Meals%' OR item_name LIKE '%Pongal%' OR item_name LIKE '%Curd Rice%' 
   OR item_name LIKE '%Lemon Rice%' OR item_name LIKE '%Tomato Rice%' OR item_name LIKE '%Bisi Bele Bath%';

-- 10. Fish Fry & Seafood (Strictly Fish and Prawns only)
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Fish%' OR item_name LIKE '%Prawn%' OR item_name LIKE '%Crab%';

-- 11. Curries, Gravies, Paneer, Dal, Kurma (Rich curry bowl)
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Masala%' OR item_name LIKE '%Gravy%' OR item_name LIKE '%Curry%' OR item_name LIKE '%Dal%' 
   OR item_name LIKE '%Kurma%' OR item_name LIKE '%Paneer%' OR item_name LIKE '%Kofta%' OR item_name LIKE '%Butter Chicken%';

-- 12. Burgers
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Burger%';

-- 13. Pizzas & Garlic Bread
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Pizza%' OR item_name LIKE '%Bread%';

-- 14. Shawarma & Wraps
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Shawarma%' OR item_name LIKE '%Wrap%' OR item_name LIKE '%Roll%';

-- 15. Fried Rice
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Fried Rice%';

-- 16. Noodles & Pasta
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1585032226651-759b368d7246?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Noodles%' OR item_name LIKE '%Pasta%';

-- 17. Momos
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1625246333195-78d9c38ad449?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Momo%';

-- 18. Fries, Vada, Spring Rolls & Finger Snacks
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1576107232684-1279f3908594?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Fries%' OR item_name LIKE '%Rings%' OR item_name LIKE '%Popper%' OR item_name LIKE '%Vada%' 
   OR item_name LIKE '%Spring Roll%' OR item_name LIKE '%Samosa%';

-- 19. Soups
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Soup%' OR item_name LIKE '%Broth%';

-- 20. Milkshakes, Thickshakes & Smoothies
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Shake%' OR item_name LIKE '%Smoothie%' OR item_name LIKE '%Rose Milk%';

-- 21. Coffee & Degree Filter Coffee
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Coffee%' OR item_name LIKE '%Tea%' OR item_name LIKE '%Badam Milk%';

-- 22. Coolers, Mojitos & Sarbath
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Mojito%' OR item_name LIKE '%Cooler%' OR item_name LIKE '%Sarbath%' OR item_name LIKE '%Sherbet%' OR item_name LIKE '%Lagoon%';

-- 23. Desserts, Brownies, Cakes, Gulab Jamun
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Cake%' OR item_name LIKE '%Brownie%' OR item_name LIKE '%Jamun%' OR item_name LIKE '%Cheesecake%' OR item_name LIKE '%Mysore Pak%';

