USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- Update Egg Kothu Parotta across Restaurants 1, 2, 3, and 4
UPDATE menu_items SET image_url = 'images/menu/new_kothu_parotta.jpg'
WHERE restaurant_id IN (1, 2, 3, 4) AND item_name LIKE '%Kothu Parotta%';

-- Restaurant 4: Siva Biryani Hotel
UPDATE menu_items SET image_url = 'images/menu/ponram_parotta.jpg'
WHERE restaurant_id = 4 AND (item_name LIKE '%Parotta%' OR item_name LIKE '%Ceylon Egg Roti%') AND item_name NOT LIKE '%Kothu Parotta%';

UPDATE menu_items SET image_url = 'images/menu/kola_urundai.jpg'
WHERE restaurant_id = 4 AND item_name LIKE '%Kola Urundai%';

UPDATE menu_items SET image_url = 'images/menu/thal_kadai_chicken.jpg'
WHERE restaurant_id = 4 AND item_name LIKE '%Kadai Chicken%';

UPDATE menu_items SET image_url = 'images/menu/thal_tandoori_chicken.jpg'
WHERE restaurant_id = 4 AND item_name LIKE '%Tandoori Chicken%';

UPDATE menu_items SET image_url = 'images/menu/thal_chicken_tikka.jpg'
WHERE restaurant_id = 4 AND (item_name LIKE '%Chicken Tikka%' OR item_name LIKE '%Kebab%');

UPDATE menu_items SET image_url = 'images/menu/thal_kari_dosa.jpg'
WHERE restaurant_id = 4 AND item_name LIKE '%Dosa%';
