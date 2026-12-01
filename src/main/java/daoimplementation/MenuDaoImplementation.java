package daoimplementation;

import dao.MenuDao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.MenuCategory;
import model.MenuItem;
import util.DBConnection;

/**
 * JDBC implementation of MenuDao.
 */
public class MenuDaoImplementation implements MenuDao {

    private static final String SELECT_CATEGORIES_SQL =
            "SELECT * FROM menu_categories WHERE restaurant_id = ? ORDER BY category_id ASC";

    private static final String SELECT_ITEMS_SQL =
            "SELECT * FROM menu_items WHERE restaurant_id = ? ORDER BY category_id ASC, item_id ASC";

    private static final String SELECT_ITEM_BY_ID_SQL =
            "SELECT * FROM menu_items WHERE item_id = ?";

    @Override
    public List<MenuCategory> getCategoriesByRestaurant(int restaurantId) {
        List<MenuCategory> categories = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_CATEGORIES_SQL)) {
            ps.setInt(1, restaurantId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MenuCategory cat = new MenuCategory();
                    cat.setCategoryId(rs.getInt("category_id"));
                    cat.setRestaurantId(rs.getInt("restaurant_id"));
                    cat.setCategoryName(rs.getString("category_name"));
                    cat.setDescription(rs.getString("description"));
                    categories.add(cat);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return categories;
    }

    @Override
    public List<MenuItem> getMenuItemsByRestaurant(int restaurantId) {
        List<MenuItem> items = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ITEMS_SQL)) {
            ps.setInt(1, restaurantId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(extractMenuItem(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    @Override
    public MenuItem getMenuItemById(int itemId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ITEM_BY_ID_SQL)) {
            ps.setInt(1, itemId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractMenuItem(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private MenuItem extractMenuItem(ResultSet rs) throws SQLException {
        MenuItem item = new MenuItem();
        item.setItemId(rs.getInt("item_id"));
        item.setRestaurantId(rs.getInt("restaurant_id"));
        item.setCategoryId(rs.getInt("category_id"));
        item.setItemName(rs.getString("item_name"));
        item.setDescription(rs.getString("description"));
        item.setPrice(rs.getBigDecimal("price"));
        item.setImageUrl(rs.getString("image_url"));
        item.setAvailable(rs.getBoolean("is_available"));
        item.setCreatedAt(rs.getTimestamp("created_at"));
        return item;
    }
}
