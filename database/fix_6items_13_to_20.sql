USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/badam_milk.jpg'
WHERE restaurant_id BETWEEN 13 AND 20 AND item_name LIKE '%Badam Milk%';

UPDATE menu_items SET image_url = 'images/menu/jeera_rice.jpg'
WHERE restaurant_id BETWEEN 13 AND 20 AND item_name LIKE '%Jeera Rice%';

UPDATE menu_items SET image_url = 'images/menu/real_biryani.jpg'
WHERE restaurant_id BETWEEN 13 AND 20 AND item_name LIKE '%Mushroom Biryani%';

UPDATE menu_items SET image_url = 'images/menu/kfc_manchurian.jpg'
WHERE restaurant_id BETWEEN 13 AND 20 AND (item_name LIKE '%Baby Corn Manchurian%' OR item_name LIKE '%Gobi 65%');

UPDATE menu_items SET image_url = 'images/menu/real_gravy_curry.jpg'
WHERE restaurant_id BETWEEN 13 AND 20 AND item_name LIKE '%Mushroom Pepper%';
