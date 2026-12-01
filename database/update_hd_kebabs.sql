USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/hd_chicken_kebab.jpg'
WHERE restaurant_id IN (1, 2, 3, 4) AND item_name LIKE '%Chicken Kebab%';

UPDATE menu_items SET image_url = 'images/menu/hd_chicken_tikka.jpg'
WHERE restaurant_id IN (1, 2, 3, 4) AND item_name LIKE '%Chicken Tikka%';

UPDATE menu_items SET image_url = 'images/menu/hd_malai_kebab.jpg'
WHERE restaurant_id IN (1, 2, 3, 4) AND item_name LIKE '%Murgh Malai Kebab%';
