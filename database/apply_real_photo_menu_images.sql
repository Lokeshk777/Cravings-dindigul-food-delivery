USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

-- 1. Real Biryani, Kuska, Pulao
UPDATE menu_items SET image_url = 'images/menu/real_biryani.jpg'
WHERE item_name LIKE '%Biryani%' OR item_name LIKE '%Kuska%' OR item_name LIKE '%Pulao%';

-- 2. Real Mutton Chukka, Sukka, Varuval, Kola Urundai, Bone Marrow, Liver, Brain, Kudal
UPDATE menu_items SET image_url = 'images/menu/real_mutton_chukka.jpg'
WHERE item_name LIKE '%Chukka%' OR item_name LIKE '%Sukka%' OR item_name LIKE '%Varuval%' 
   OR item_name LIKE '%Marrow%' OR item_name LIKE '%Liver%' OR item_name LIKE '%Kola%'
   OR item_name LIKE '%Brain%' OR item_name LIKE '%Kudal%';

-- 3. Real Mutton Boti Fry
UPDATE menu_items SET image_url = 'images/menu/real_boti_fry.jpg'
WHERE item_name LIKE '%Boti%';

-- 4. Real Chicken Kebab & Tikka
UPDATE menu_items SET image_url = 'images/menu/real_chicken_kebab.jpg'
WHERE item_name LIKE '%Kebab%' OR item_name LIKE '%Tikka%';

-- 5. Real Chicken 65, Lollipop, Wings, Nuggets, Popcorn, Dragon Chicken, Chintamani, Pallipalayam
UPDATE menu_items SET image_url = 'images/menu/real_chicken_65.jpg'
WHERE item_name LIKE '%65%' OR item_name LIKE '%Lollipop%' OR item_name LIKE '%Wings%' OR item_name LIKE '%Popcorn%' 
   OR item_name LIKE '%Dragon%' OR item_name LIKE '%Chintamani%' OR item_name LIKE '%Pallipalayam%' OR item_name LIKE '%Crispy Chicken%';

-- 6. Real Parotta, Bun Parotta, Kothu Parotta, Roti, Naan, Kulcha, Poori
UPDATE menu_items SET image_url = 'images/menu/real_parotta.jpg'
WHERE item_name LIKE '%Parotta%' OR item_name LIKE '%Roti%' OR item_name LIKE '%Naan%' OR item_name LIKE '%Kulcha%' OR item_name LIKE '%Poori%';

-- 7. Real Dosa (Ghee Roast, Masala, Rava, Kari Dosa, Cheese Burst, Adai, Appam)
UPDATE menu_items SET image_url = 'images/menu/real_dosa.jpg'
WHERE item_name LIKE '%Dosa%' OR item_name LIKE '%Adai%' OR item_name LIKE '%Appam%';

-- 8. Real Idli & Idiyappam
UPDATE menu_items SET image_url = 'images/menu/real_idli.jpg'
WHERE item_name LIKE '%Idli%' OR item_name LIKE '%Idiyappam%';

-- 9. Real South Indian Meals, Thali, Pongal, Curd/Lemon/Tomato Rice, Bisi Bele Bath
UPDATE menu_items SET image_url = 'images/menu/real_meals.jpg'
WHERE item_name LIKE '%Thali%' OR item_name LIKE '%Meals%' OR item_name LIKE '%Pongal%' OR item_name LIKE '%Curd Rice%' 
   OR item_name LIKE '%Lemon Rice%' OR item_name LIKE '%Tomato Rice%' OR item_name LIKE '%Bisi Bele Bath%';

-- 10. Real Fish Fry, Fish Finger, Seafood (Strictly Fish, Prawns, Crab)
UPDATE menu_items SET image_url = 'images/menu/real_fish_fry.jpg'
WHERE item_name LIKE '%Fish%' OR item_name LIKE '%Prawn%' OR item_name LIKE '%Crab%';

-- 11. Real Gravies, Curries, Paneer, Dal, Kurma, Pepper Gravy, Butter Chicken
UPDATE menu_items SET image_url = 'images/menu/real_gravy_curry.jpg'
WHERE item_name LIKE '%Masala%' OR item_name LIKE '%Gravy%' OR item_name LIKE '%Curry%' OR item_name LIKE '%Dal%' 
   OR item_name LIKE '%Kurma%' OR item_name LIKE '%Paneer%' OR item_name LIKE '%Kofta%' OR item_name LIKE '%Butter Chicken%';

-- 12. Real Gourmet Burger
UPDATE menu_items SET image_url = 'images/menu/real_burger.jpg'
WHERE item_name LIKE '%Burger%';

-- 13. Real Pizza & Stuffed Garlic Bread
UPDATE menu_items SET image_url = 'images/menu/real_pizza.jpg'
WHERE item_name LIKE '%Pizza%' OR item_name LIKE '%Bread%';

-- 14. Real Shawarma & Wraps
UPDATE menu_items SET image_url = 'images/menu/real_shawarma.jpg'
WHERE item_name LIKE '%Shawarma%' OR item_name LIKE '%Wrap%' OR item_name LIKE '%Roll%';

-- 15. Real Fried Rice
UPDATE menu_items SET image_url = 'images/menu/real_fried_rice.jpg'
WHERE item_name LIKE '%Fried Rice%';

-- 16. Real Noodles & Pasta
UPDATE menu_items SET image_url = 'images/menu/real_noodles.jpg'
WHERE item_name LIKE '%Noodles%' OR item_name LIKE '%Pasta%';

-- 17. Real Momos
UPDATE menu_items SET image_url = 'images/menu/real_momo.jpg'
WHERE item_name LIKE '%Momo%';

-- 18. Real French Fries, Onion Rings, Poppers, Vada, Samosa
UPDATE menu_items SET image_url = 'images/menu/real_fries_snacks.jpg'
WHERE item_name LIKE '%Fries%' OR item_name LIKE '%Rings%' OR item_name LIKE '%Popper%' OR item_name LIKE '%Vada%' 
   OR item_name LIKE '%Spring Roll%' OR item_name LIKE '%Samosa%';

-- 19. Real Soups
UPDATE menu_items SET image_url = 'images/menu/real_soup.jpg'
WHERE item_name LIKE '%Soup%' OR item_name LIKE '%Broth%';

-- 20. Real Milkshake, Thickshake, Smoothie, Rose Milk
UPDATE menu_items SET image_url = 'images/menu/real_milkshake.jpg'
WHERE item_name LIKE '%Shake%' OR item_name LIKE '%Smoothie%' OR item_name LIKE '%Rose Milk%';

-- 21. Real Coffee, Tea, Badam Milk
UPDATE menu_items SET image_url = 'images/menu/real_coffee_tea.jpg'
WHERE item_name LIKE '%Coffee%' OR item_name LIKE '%Tea%' OR item_name LIKE '%Badam Milk%';

-- 22. Real Coolers, Mojito, Sarbath, Sherbet
UPDATE menu_items SET image_url = 'images/menu/real_cooler_mojito.jpg'
WHERE item_name LIKE '%Mojito%' OR item_name LIKE '%Cooler%' OR item_name LIKE '%Sarbath%' OR item_name LIKE '%Sherbet%' OR item_name LIKE '%Lagoon%';

-- 23. Real Desserts, Brownies, Cakes, Gulab Jamun, Mysore Pak
UPDATE menu_items SET image_url = 'images/menu/real_dessert_brownie.jpg'
WHERE item_name LIKE '%Cake%' OR item_name LIKE '%Brownie%' OR item_name LIKE '%Jamun%' OR item_name LIKE '%Cheesecake%' OR item_name LIKE '%Mysore Pak%';

