USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/srihari_masala_dosa.jpg'
WHERE restaurant_id = 7 AND (item_name LIKE '%Ghee Roast%' OR item_name LIKE '%Masala Dosa%' OR item_name LIKE '%Cheese Burst Dosa%');

UPDATE menu_items SET image_url = 'images/menu/srihari_rava_dosa.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Rava%';

UPDATE menu_items SET image_url = 'images/menu/srihari_medhu_vada.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Vada%';

UPDATE menu_items SET image_url = 'images/menu/srihari_ven_pongal.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Pongal%';

UPDATE menu_items SET image_url = 'images/menu/srihari_curd_rice.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Curd Rice%';

UPDATE menu_items SET image_url = 'images/menu/srihari_lemon_rice.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Lemon Rice%';

UPDATE menu_items SET image_url = 'images/menu/srihari_bisi_bele_bath.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Bisi Bele Bath%';

UPDATE menu_items SET image_url = 'images/menu/srihari_tomato_rice.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Tomato Rice%';

UPDATE menu_items SET image_url = 'images/menu/real_gravy_curry.jpg'
WHERE restaurant_id = 7 AND (item_name LIKE '%Mushroom Pepper%' OR item_name LIKE '%Baby Corn%');

UPDATE menu_items SET image_url = 'images/menu/srihari_kadai_paneer.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Kadai Paneer%';

UPDATE menu_items SET image_url = 'images/menu/real_biryani.jpg'
WHERE restaurant_id = 7 AND (item_name LIKE '%Mushroom Biryani%' OR item_name LIKE '%Jeera Rice%');

UPDATE menu_items SET image_url = 'images/menu/srihari_butter_naan.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Naan%';

UPDATE menu_items SET image_url = 'images/menu/srihari_tandoori_roti.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Tandoori Roti%';

UPDATE menu_items SET image_url = 'images/menu/srihari_set_dosa.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Set Dosa%';

UPDATE menu_items SET image_url = 'images/menu/srihari_adai_avial.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Adai Avial%';

UPDATE menu_items SET image_url = 'images/menu/srihari_appam.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Appam%';

UPDATE menu_items SET image_url = 'images/menu/srihari_idiyappam.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Idiyappam%';

UPDATE menu_items SET image_url = 'images/menu/srihari_spring_rolls.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Spring Roll%';

UPDATE menu_items SET image_url = 'images/menu/real_milkshake.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Badam Milk%';

UPDATE menu_items SET image_url = 'images/menu/srihari_gulab_jamun.jpg'
WHERE restaurant_id = 7 AND item_name LIKE '%Gulab Jamun%';

