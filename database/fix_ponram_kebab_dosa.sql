USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/thal_tandoori_chicken.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Tandoori Chicken%';

UPDATE menu_items SET image_url = 'images/menu/thal_chicken_tikka.jpg'
WHERE restaurant_id = 2 AND (item_name LIKE '%Chicken Tikka%' OR item_name LIKE '%Kebab%');

UPDATE menu_items SET image_url = 'images/menu/thal_kari_dosa.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Kari Dosa%';
