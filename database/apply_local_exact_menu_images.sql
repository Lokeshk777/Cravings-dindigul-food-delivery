USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- 1. Exact Mutton Chukka, Sukka, Varuval, Marrow -> local images/menu/mutton_chukka.svg
UPDATE menu_items SET image_url = 'images/menu/mutton_chukka.svg'
WHERE item_name LIKE '%Chukka%' OR item_name LIKE '%Sukka%' OR item_name LIKE '%Varuval%' 
   OR item_name LIKE '%Marrow%' OR item_name LIKE '%Liver%' OR item_name LIKE '%Kola%'
   OR item_name LIKE '%Brain%' OR item_name LIKE '%Kudal%';

-- 2. Exact Boti Fry -> local images/menu/boti_fry.svg
UPDATE menu_items SET image_url = 'images/menu/boti_fry.svg'
WHERE item_name LIKE '%Boti%';

-- 3. Exact Chicken Kebab, Tikka -> local images/menu/chicken_kebab.svg
UPDATE menu_items SET image_url = 'images/menu/chicken_kebab.svg'
WHERE item_name LIKE '%Kebab%' OR item_name LIKE '%Tikka%';

-- 4. Exact Dosa (Ghee Roast, Masala, Rava, Kari Dosa) -> local images/menu/dosa.svg
UPDATE menu_items SET image_url = 'images/menu/dosa.svg'
WHERE item_name LIKE '%Dosa%' OR item_name LIKE '%Adai%' OR item_name LIKE '%Appam%';

-- 5. Exact Idli, Idiyappam -> local images/menu/idli.svg
UPDATE menu_items SET image_url = 'images/menu/idli.svg'
WHERE item_name LIKE '%Idli%' OR item_name LIKE '%Idiyappam%';

-- 6. Exact Parotta, Salna, Roti -> local images/menu/parotta.svg
UPDATE menu_items SET image_url = 'images/menu/parotta.svg'
WHERE item_name LIKE '%Parotta%' OR item_name LIKE '%Roti%' OR item_name LIKE '%Naan%' OR item_name LIKE '%Kulcha%';

-- 7. Exact Biryani, Kuska -> local images/menu/biryani.svg
UPDATE menu_items SET image_url = 'images/menu/biryani.svg'
WHERE item_name LIKE '%Biryani%' OR item_name LIKE '%Kuska%' OR item_name LIKE '%Pulao%';

-- 8. Exact Fish Fry & Seafood -> local images/menu/fish_fry.svg
UPDATE menu_items SET image_url = 'images/menu/fish_fry.svg'
WHERE item_name LIKE '%Fish%' OR item_name LIKE '%Prawn%' OR item_name LIKE '%Crab%';

-- 9. Exact Milkshake, Thickshake, Smoothie -> local images/menu/milkshake.svg
UPDATE menu_items SET image_url = 'images/menu/milkshake.svg'
WHERE item_name LIKE '%Shake%' OR item_name LIKE '%Smoothie%' OR item_name LIKE '%Rose Milk%';

