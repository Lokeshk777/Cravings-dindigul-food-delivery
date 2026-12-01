USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/thal_parotta.jpg'
WHERE restaurant_id = 1 AND (item_name LIKE '%Parotta%' OR item_name LIKE '%Ceylon Egg Roti%');

UPDATE menu_items SET image_url = 'images/menu/thal_kothu_parotta.jpg'
WHERE restaurant_id = 1 AND item_name LIKE '%Kothu Parotta%';

UPDATE menu_items SET image_url = 'images/menu/thal_kari_dosa.jpg'
WHERE restaurant_id = 1 AND item_name LIKE '%Dosa%';

UPDATE menu_items SET image_url = 'images/menu/thal_tandoori_chicken.jpg'
WHERE restaurant_id = 1 AND item_name LIKE '%Tandoori Chicken%';

UPDATE menu_items SET image_url = 'images/menu/thal_chicken_tikka.jpg'
WHERE restaurant_id = 1 AND (item_name LIKE '%Chicken Tikka%' OR item_name LIKE '%Kebab%');

UPDATE menu_items SET image_url = 'images/menu/thal_kadai_chicken.jpg'
WHERE restaurant_id = 1 AND item_name LIKE '%Kadai Chicken%';

UPDATE menu_items SET image_url = 'images/menu/thal_fish_fingers.jpg'
WHERE restaurant_id = 1 AND item_name LIKE '%Fish Finger%';

UPDATE menu_items SET image_url = 'images/menu/thal_fish_fry.jpg'
WHERE restaurant_id = 1 AND item_name LIKE '%Chettinad Fish Fry%';

UPDATE menu_items SET image_url = 'images/menu/real_mutton_chukka.jpg'
WHERE restaurant_id = 1 AND (item_name LIKE '%Mutton Chukka%' OR item_name LIKE '%Kola Urundai%' OR item_name LIKE '%Mutton Brain%');
