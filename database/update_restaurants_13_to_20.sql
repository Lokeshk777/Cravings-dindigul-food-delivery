USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- ============================================================
-- Veg Restaurants (13: A2B, 14: Gowri Krishna, 15: Arupadai)
-- ============================================================
UPDATE menu_items SET image_url = 'images/menu/srihari_masala_dosa.jpg'
WHERE restaurant_id IN (13, 14, 15) AND (item_name LIKE '%Ghee Roast%' OR item_name LIKE '%Masala Dosa%' OR item_name LIKE '%Cheese Burst Dosa%');

UPDATE menu_items SET image_url = 'images/menu/srihari_rava_dosa.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Rava%';

UPDATE menu_items SET image_url = 'images/menu/srihari_medhu_vada.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Vada%';

UPDATE menu_items SET image_url = 'images/menu/srihari_ven_pongal.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Pongal%';

UPDATE menu_items SET image_url = 'images/menu/srihari_curd_rice.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Curd Rice%';

UPDATE menu_items SET image_url = 'images/menu/srihari_lemon_rice.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Lemon Rice%';

UPDATE menu_items SET image_url = 'images/menu/srihari_bisi_bele_bath.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Bisi Bele Bath%';

UPDATE menu_items SET image_url = 'images/menu/srihari_tomato_rice.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Tomato Rice%';

UPDATE menu_items SET image_url = 'images/menu/srihari_kadai_paneer.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Kadai Paneer%';

UPDATE menu_items SET image_url = 'images/menu/srihari_butter_naan.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Naan%';

UPDATE menu_items SET image_url = 'images/menu/srihari_tandoori_roti.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Tandoori Roti%';

UPDATE menu_items SET image_url = 'images/menu/srihari_set_dosa.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Set Dosa%';

UPDATE menu_items SET image_url = 'images/menu/srihari_adai_avial.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Adai Avial%';

UPDATE menu_items SET image_url = 'images/menu/srihari_appam.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Appam%';

UPDATE menu_items SET image_url = 'images/menu/srihari_idiyappam.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Idiyappam%';

UPDATE menu_items SET image_url = 'images/menu/srihari_spring_rolls.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Spring Roll%';

UPDATE menu_items SET image_url = 'images/menu/real_milkshake.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Badam Milk%';

UPDATE menu_items SET image_url = 'images/menu/srihari_gulab_jamun.jpg'
WHERE restaurant_id IN (13, 14, 15) AND item_name LIKE '%Gulab Jamun%';

-- ============================================================
-- Fast Food / Pizza / Grill / Shawarma (16..20)
-- ============================================================
UPDATE menu_items SET image_url = 'images/menu/lantern_falafel.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Falafel%';

UPDATE menu_items SET image_url = 'images/menu/lantern_mexican_wrap.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Mexican Chicken Wrap%';

UPDATE menu_items SET image_url = 'images/menu/kfc_momos.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Momo%';

UPDATE menu_items SET image_url = 'images/menu/kfc_jalapeno_poppers.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Popper%';

UPDATE menu_items SET image_url = 'images/menu/kfc_manchurian.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Manchurian%';

UPDATE menu_items SET image_url = 'images/menu/kfc_grilled_chicken.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Grilled Chicken%';

UPDATE menu_items SET image_url = 'images/menu/hd_chicken_tikka.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%BBQ Chicken Tikka%';

UPDATE menu_items SET image_url = 'images/menu/kfc_garlic_bread.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Garlic Bread%';

UPDATE menu_items SET image_url = 'images/menu/kfc_white_pasta.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%White Sauce%';

UPDATE menu_items SET image_url = 'images/menu/kfc_red_pasta.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND (item_name LIKE '%Arrabbiata%' OR item_name LIKE '%Mixed Sauce%');

UPDATE menu_items SET image_url = 'images/menu/kfc_onion_rings.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Onion Rings%';

UPDATE menu_items SET image_url = 'images/menu/strawberry_smoothie.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Strawberry Bliss Smoothie%';

UPDATE menu_items SET image_url = 'images/menu/kfc_iced_tea.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Iced Lemon Mint Tea%';

UPDATE menu_items SET image_url = 'images/menu/kfc_lava_cake.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Lava Cake%';

UPDATE menu_items SET image_url = 'images/menu/kfc_sizzling_brownie.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Brownie%';

UPDATE menu_items SET image_url = 'images/menu/kfc_cheesecake.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Cheesecake%';

UPDATE menu_items SET image_url = 'images/menu/srihari_spring_rolls.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Spring Roll%';

UPDATE menu_items SET image_url = 'images/menu/kfc_club_sandwich.jpg'
WHERE restaurant_id IN (16, 17, 18, 19, 20) AND item_name LIKE '%Club Sandwich%';
