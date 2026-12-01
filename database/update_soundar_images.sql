USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/real_biryani.jpg'
WHERE restaurant_id = 12 AND (item_name LIKE '%Biryani%' OR item_name LIKE '%Kuska%');

UPDATE menu_items SET image_url = 'images/menu/real_mutton_chukka.jpg'
WHERE restaurant_id = 12 AND (item_name LIKE '%Chukka%' OR item_name LIKE '%Varuval%' OR item_name LIKE '%Liver%' OR item_name LIKE '%Brain%' OR item_name LIKE '%Kudal%' OR item_name LIKE '%Marrow%' OR item_name LIKE '%Sukka%');

UPDATE menu_items SET image_url = 'images/menu/real_boti_fry.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Boti%';

UPDATE menu_items SET image_url = 'images/menu/kola_urundai.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Kola Urundai%';

UPDATE menu_items SET image_url = 'images/menu/real_chicken_65.jpg'
WHERE restaurant_id = 12 AND (item_name LIKE '%65%' OR item_name LIKE '%Chintamani%' OR item_name LIKE '%Pallipalayam%' OR item_name LIKE '%Lollipop%' OR item_name LIKE '%Dragon%' OR item_name LIKE '%Chilli Chicken%' OR item_name LIKE '%Manchurian%' OR item_name LIKE '%Ghee Roast%');

UPDATE menu_items SET image_url = 'images/menu/ponram_parotta.jpg'
WHERE restaurant_id = 12 AND (item_name LIKE '%Parotta%' OR item_name LIKE '%Ceylon Egg Roti%') AND item_name NOT LIKE '%Kothu Parotta%';

UPDATE menu_items SET image_url = 'images/menu/new_kothu_parotta.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Kothu Parotta%';

UPDATE menu_items SET image_url = 'images/menu/thal_fish_fry.jpg'
WHERE restaurant_id = 12 AND (item_name LIKE '%Fish Fry%' OR item_name LIKE '%Prawn%' OR item_name LIKE '%Crab%');

UPDATE menu_items SET image_url = 'images/menu/thal_fish_fingers.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Fish Finger%';

UPDATE menu_items SET image_url = 'images/menu/thal_kadai_chicken.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Kadai Chicken%';

UPDATE menu_items SET image_url = 'images/menu/thal_tandoori_chicken.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Tandoori Chicken%';

UPDATE menu_items SET image_url = 'images/menu/hd_chicken_kebab.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Chicken Kebab%';

UPDATE menu_items SET image_url = 'images/menu/hd_chicken_tikka.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Chicken Tikka%';

UPDATE menu_items SET image_url = 'images/menu/hd_malai_kebab.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Murgh Malai Kebab%';

UPDATE menu_items SET image_url = 'images/menu/thal_kari_dosa.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Dosa%';

UPDATE menu_items SET image_url = 'images/menu/real_gravy_curry.jpg'
WHERE restaurant_id = 12 AND (item_name LIKE '%Gravy%' OR item_name LIKE '%Masala%' OR item_name LIKE '%Egg Roast%');

UPDATE menu_items SET image_url = 'images/menu/real_fried_rice.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Fried Rice%';

UPDATE menu_items SET image_url = 'images/menu/real_noodles.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Noodles%';

UPDATE menu_items SET image_url = 'images/menu/real_soup.jpg'
WHERE restaurant_id = 12 AND (item_name LIKE '%Soup%' OR item_name LIKE '%Broth%');

UPDATE menu_items SET image_url = 'images/menu/real_cooler_mojito.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Sarbath%';

UPDATE menu_items SET image_url = 'images/menu/real_milkshake.jpg'
WHERE restaurant_id = 12 AND item_name LIKE '%Rose Milk%';
