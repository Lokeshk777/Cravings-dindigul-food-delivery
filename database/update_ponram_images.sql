USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- Restaurant 1: Mutton Kola Urundai
UPDATE menu_items SET image_url = 'images/menu/kola_urundai.jpg'
WHERE restaurant_id = 1 AND item_name LIKE '%Kola Urundai%';

-- Restaurant 2: Ponram MultiCuisine (distinct images from Restaurant 1)
UPDATE menu_items SET image_url = 'images/menu/ponram_parotta.jpg'
WHERE restaurant_id = 2 AND (item_name LIKE '%Parotta%' OR item_name LIKE '%Ceylon Egg Roti%');

UPDATE menu_items SET image_url = 'images/menu/ponram_kothu_parotta.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Kothu Parotta%';

UPDATE menu_items SET image_url = 'images/menu/kola_urundai.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Kola Urundai%';

UPDATE menu_items SET image_url = 'images/menu/ponram_fish_fingers.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Fish Finger%';

UPDATE menu_items SET image_url = 'images/menu/ponram_dosa.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Dosa%';

UPDATE menu_items SET image_url = 'images/menu/real_gravy_curry.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Kadai Chicken%';

UPDATE menu_items SET image_url = 'images/menu/real_chicken_kebab.jpg'
WHERE restaurant_id = 2 AND (item_name LIKE '%Tandoori Chicken%' OR item_name LIKE '%Chicken Tikka%' OR item_name LIKE '%Kebab%');

UPDATE menu_items SET image_url = 'images/menu/real_mutton_chukka.jpg'
WHERE restaurant_id = 2 AND item_name LIKE '%Mutton Brain%';
