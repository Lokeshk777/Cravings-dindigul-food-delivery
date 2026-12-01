USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/srihari_tomato_rice.jpg'
WHERE restaurant_id = 5 AND item_name LIKE '%Tomato Rice%';

UPDATE menu_items SET image_url = 'images/menu/srihari_kadai_paneer.jpg'
WHERE restaurant_id = 5 AND item_name LIKE '%Kadai Paneer%';

UPDATE menu_items SET image_url = 'images/menu/srihari_tandoori_roti.jpg'
WHERE restaurant_id = 5 AND item_name LIKE '%Tandoori Roti%';

UPDATE menu_items SET image_url = 'images/menu/srihari_set_dosa.jpg'
WHERE restaurant_id = 5 AND item_name LIKE '%Set Dosa%';

UPDATE menu_items SET image_url = 'images/menu/srihari_adai_avial.jpg'
WHERE restaurant_id = 5 AND item_name LIKE '%Adai Avial%';
