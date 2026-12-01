package dao;

import java.util.List;
import model.MenuCategory;
import model.MenuItem;

/**
 * DAO interface for restaurant-specific menu categories and items.
 */
public interface MenuDao {

    List<MenuCategory> getCategoriesByRestaurant(int restaurantId);

    List<MenuItem> getMenuItemsByRestaurant(int restaurantId);

    MenuItem getMenuItemById(int itemId);
}
