USE online_food_delivery_app;
SET SQL_SAFE_UPDATES = 0;

UPDATE menu_items m
JOIN restaurants r ON m.restaurant_id = r.restaurant_id
SET m.item_name = CONCAT(SUBSTRING_INDEX(r.name, ' ', 1), ' - ', m.item_name)
WHERE m.item_name NOT LIKE CONCAT(SUBSTRING_INDEX(r.name, ' ', 1), ' - %');
