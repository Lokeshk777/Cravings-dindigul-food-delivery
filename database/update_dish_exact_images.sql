USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- 1. Biryani & Rice dishes
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Biryani%' OR item_name LIKE '%Kuska%' OR item_name LIKE '%Pulao%';

-- 2. Dosa & Crepes
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Dosa%' OR item_name LIKE '%Adai%' OR item_name LIKE '%Appam%';

-- 3. Idli & Idiyappam
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Idli%' OR item_name LIKE '%Idiyappam%';

-- 4. Parotta, Roti & Naan
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Parotta%' OR item_name LIKE '%Roti%' OR item_name LIKE '%Naan%' OR item_name LIKE '%Kulcha%' OR item_name LIKE '%Poori%';

-- 5. Burgers
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Burger%';

-- 6. Pizzas & Garlic Bread
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Pizza%' OR item_name LIKE '%Bread%';

-- 7. Shawarma & Wraps
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Shawarma%' OR item_name LIKE '%Wrap%' OR item_name LIKE '%Roll%';

-- 8. Fried Chicken, Lollipop, Wings, Nuggets, 65 & Popcorn
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1626645738196-c2a7c87a8f58?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%65%' OR item_name LIKE '%Crispy%' OR item_name LIKE '%Lollipop%' OR item_name LIKE '%Wings%' OR item_name LIKE '%Popcorn%' OR item_name LIKE '%Fried Chicken%';

-- 9. Tandoori, Tikka, Kebab & BBQ
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1599488615731-7e5c2823ff28?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Tandoori%' OR item_name LIKE '%Tikka%' OR item_name LIKE '%Kebab%' OR item_name LIKE '%BBQ%' OR item_name LIKE '%Grilled%';

-- 10. Mutton Chukka, Kola, Liver, Boti & Meat Roasts
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Chukka%' OR item_name LIKE '%Kola%' OR item_name LIKE '%Liver%' OR item_name LIKE '%Boti%' OR item_name LIKE '%Brain%' OR item_name LIKE '%Marrow%' OR item_name LIKE '%Sukka%' OR item_name LIKE '%Varuval%' OR item_name LIKE '%Chintamani%';

-- 11. South Indian Meals, Thali & Curd/Lemon/Tomato Rice
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Thali%' OR item_name LIKE '%Meals%' OR item_name LIKE '%Rice%' AND item_name NOT LIKE '%Fried Rice%' AND item_name NOT LIKE '%Biryani%' AND item_name NOT LIKE '%Kuska%' AND item_name NOT LIKE '%Pulao%';

-- 12. Curries, Gravies, Paneer, Dal & Masala
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Masala%' OR item_name LIKE '%Gravy%' OR item_name LIKE '%Curry%' OR item_name LIKE '%Dal%' OR item_name LIKE '%Kurma%' OR item_name LIKE '%Paneer%' OR item_name LIKE '%Kofta%';

-- 13. Fish, Prawns & Crab Seafood
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1534939561126-855b8675edd7?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Fish%' OR item_name LIKE '%Prawn%' OR item_name LIKE '%Crab%';

-- 14. Fried Rice
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Fried Rice%';

-- 15. Noodles & Pasta
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1585032226651-759b368d7246?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Noodles%' OR item_name LIKE '%Pasta%';

-- 16. Momos & Dumplings
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1625246333195-78d9c38ad449?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Momo%';

-- 17. French Fries, Onion Rings & Finger Snacks
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1576107232684-1279f3908594?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Fries%' OR item_name LIKE '%Rings%' OR item_name LIKE '%Popper%' OR item_name LIKE '%Vada%' OR item_name LIKE '%Spring Roll%';

-- 18. Soups
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Soup%' OR item_name LIKE '%Broth%';

-- 19. Milkshakes, Cold Coffee, Thickshakes & Smoothies
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Shake%' OR item_name LIKE '%Smoothie%' OR item_name LIKE '%Cold Coffee%' OR item_name LIKE '%Rose Milk%';

-- 20. Coffee & Hot Tea
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Coffee%' AND item_name NOT LIKE '%Cold Coffee%' OR item_name LIKE '%Tea%' OR item_name LIKE '%Badam Milk%';

-- 21. Coolers, Mojito & Mocktails
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Mojito%' OR item_name LIKE '%Cooler%' OR item_name LIKE '%Sarbath%' OR item_name LIKE '%Sherbet%' OR item_name LIKE '%Lagoon%';

-- 22. Cakes, Brownies & Desserts
UPDATE menu_items SET image_url = 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=600&q=80'
WHERE item_name LIKE '%Cake%' OR item_name LIKE '%Brownie%' OR item_name LIKE '%Jamun%' OR item_name LIKE '%Cheesecake%' OR item_name LIKE '%Mysore Pak%';

