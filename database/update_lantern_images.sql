USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items SET image_url = 'images/menu/lantern_falafel.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Falafel%';

UPDATE menu_items SET image_url = 'images/menu/lantern_mexican_wrap.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Mexican Chicken Wrap%';

UPDATE menu_items SET image_url = 'images/menu/kfc_momos.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Momo%';

UPDATE menu_items SET image_url = 'images/menu/kfc_jalapeno_poppers.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Popper%';

UPDATE menu_items SET image_url = 'images/menu/kfc_manchurian.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Manchurian%';

UPDATE menu_items SET image_url = 'images/menu/kfc_grilled_chicken.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Grilled Chicken%';

UPDATE menu_items SET image_url = 'images/menu/hd_chicken_tikka.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%BBQ Chicken Tikka%';

UPDATE menu_items SET image_url = 'images/menu/kfc_white_pasta.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%White Sauce%';

UPDATE menu_items SET image_url = 'images/menu/kfc_red_pasta.jpg'
WHERE restaurant_id = 11 AND (item_name LIKE '%Arrabbiata%' OR item_name LIKE '%Mixed Sauce%');

UPDATE menu_items SET image_url = 'images/menu/kfc_onion_rings.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Onion Rings%';

UPDATE menu_items SET image_url = 'images/menu/strawberry_smoothie.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Strawberry Bliss Smoothie%';

UPDATE menu_items SET image_url = 'images/menu/kfc_iced_tea.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Iced Lemon Mint Tea%';

UPDATE menu_items SET image_url = 'images/menu/kfc_lava_cake.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Lava Cake%';

UPDATE menu_items SET image_url = 'images/menu/kfc_sizzling_brownie.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Brownie%';

UPDATE menu_items SET image_url = 'images/menu/kfc_cheesecake.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Cheesecake%';

UPDATE menu_items SET image_url = 'images/menu/srihari_spring_rolls.jpg'
WHERE restaurant_id = 11 AND item_name LIKE '%Spring Roll%';
