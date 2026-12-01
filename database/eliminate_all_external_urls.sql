USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- 1. Tandoori & Grilled items -> real_chicken_kebab.jpg
UPDATE menu_items SET image_url = 'images/menu/real_chicken_kebab.jpg'
WHERE item_name LIKE '%Tandoori%' OR item_name LIKE '%Grilled%' OR item_name LIKE '%BBQ%';

-- 2. Chicken Roast, Ghee Roast, Dry, Manchurian -> real_chicken_65.jpg
UPDATE menu_items SET image_url = 'images/menu/real_chicken_65.jpg'
WHERE item_name LIKE '%Ghee Roast%' OR item_name LIKE '%Chilli Chicken%' OR item_name LIKE '%Manchurian%' OR item_name LIKE '%Hot & Crispy%';

-- 3. Mushroom & Veg Fries/Manchurian -> real_fries_snacks.jpg
UPDATE menu_items SET image_url = 'images/menu/real_fries_snacks.jpg'
WHERE item_name LIKE '%Mushroom%' OR item_name LIKE '%Baby Corn%';

-- 4. Jeera Rice, Flavored Rice -> real_meals.jpg
UPDATE menu_items SET image_url = 'images/menu/real_meals.jpg'
WHERE item_name LIKE '%Jeera Rice%';

-- 5. Wraps, Falafel, Sandwiches -> real_shawarma.jpg
UPDATE menu_items SET image_url = 'images/menu/real_shawarma.jpg'
WHERE item_name LIKE '%Falafel%' OR item_name LIKE '%Sandwich%';

-- 6. Guarantee absolutely NO external URLs remaining in menu_items
UPDATE menu_items SET image_url = 'images/menu/real_biryani.jpg' WHERE image_url LIKE 'http%' AND item_name LIKE '%Biryani%';
UPDATE menu_items SET image_url = 'images/menu/real_dosa.jpg' WHERE image_url LIKE 'http%' AND item_name LIKE '%Dosa%';
UPDATE menu_items SET image_url = 'images/menu/real_meals.jpg' WHERE image_url LIKE 'http%' AND item_name LIKE '%Meals%';
UPDATE menu_items SET image_url = 'images/menu/real_chicken_65.jpg' WHERE image_url LIKE 'http%';

