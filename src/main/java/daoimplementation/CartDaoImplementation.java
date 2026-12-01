package daoimplementation;

import dao.CartDao;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Cart;
import model.CartItem;
import util.DBConnection;

/**
 * JDBC implementation of CartDao supporting separate carts per restaurant.
 */
public class CartDaoImplementation implements CartDao {

    private static final String SELECT_ACTIVE_CART_SQL =
            "SELECT c.*, r.name AS restaurant_name FROM carts c "
            + "JOIN restaurants r ON c.restaurant_id = r.restaurant_id "
            + "WHERE c.user_id = ? AND c.restaurant_id = ? AND c.cart_status = 'ACTIVE'";

    private static final String INSERT_CART_SQL =
            "INSERT INTO carts (user_id, restaurant_id, cart_status) VALUES (?, ?, 'ACTIVE')";

    private static final String SELECT_ACTIVE_CARTS_BY_USER_SQL =
            "SELECT c.*, r.name AS restaurant_name FROM carts c "
            + "JOIN restaurants r ON c.restaurant_id = r.restaurant_id "
            + "WHERE c.user_id = ? AND c.cart_status = 'ACTIVE' "
            + "AND EXISTS (SELECT 1 FROM cart_items ci WHERE ci.cart_id = c.cart_id) "
            + "ORDER BY c.updated_at DESC";

    private static final String SELECT_CART_ITEMS_SQL =
            "SELECT ci.*, mi.item_name, mi.image_url FROM cart_items ci "
            + "JOIN menu_items mi ON ci.item_id = mi.item_id "
            + "WHERE ci.cart_id = ? ORDER BY ci.cart_item_id ASC";

    private static final String UPSERT_CART_ITEM_SQL =
            "INSERT INTO cart_items (cart_id, item_id, quantity, unit_price) VALUES (?, ?, 1, ?) "
            + "ON DUPLICATE KEY UPDATE quantity = quantity + 1, unit_price = VALUES(unit_price)";

    private static final String UPDATE_QTY_SQL =
            "UPDATE cart_items ci JOIN carts c ON ci.cart_id = c.cart_id "
            + "SET ci.quantity = ? WHERE ci.cart_item_id = ? AND c.user_id = ?";

    private static final String DELETE_ITEM_SQL =
            "DELETE ci FROM cart_items ci JOIN carts c ON ci.cart_id = c.cart_id "
            + "WHERE ci.cart_item_id = ? AND c.user_id = ?";

    private static final String CLEAR_CART_SQL =
            "DELETE ci FROM cart_items ci JOIN carts c ON ci.cart_id = c.cart_id "
            + "WHERE ci.cart_id = ? AND c.user_id = ?";

    private static final String COUNT_USER_ITEMS_SQL =
            "SELECT COALESCE(SUM(ci.quantity), 0) AS total_qty "
            + "FROM cart_items ci JOIN carts c ON ci.cart_id = c.cart_id "
            + "WHERE c.user_id = ? AND c.cart_status = 'ACTIVE'";

    @Override
    public Cart getActiveCart(int userId, int restaurantId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ACTIVE_CART_SQL)) {
            ps.setInt(1, userId);
            ps.setInt(2, restaurantId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractCart(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public int createCart(int userId, int restaurantId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_CART_SQL, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, userId);
            ps.setInt(2, restaurantId);
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) {
                    return keys.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    @Override
    public List<Cart> getActiveCartsByUser(int userId) {
        List<Cart> carts = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ACTIVE_CARTS_BY_USER_SQL)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    carts.add(extractCart(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return carts;
    }

    @Override
    public List<CartItem> getCartItems(int cartId) {
        List<CartItem> items = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_CART_ITEMS_SQL)) {
            ps.setInt(1, cartId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CartItem item = new CartItem();
                    item.setCartItemId(rs.getInt("cart_item_id"));
                    item.setCartId(rs.getInt("cart_id"));
                    item.setItemId(rs.getInt("item_id"));
                    item.setItemName(rs.getString("item_name"));
                    item.setImageUrl(rs.getString("image_url"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setUnitPrice(rs.getBigDecimal("unit_price"));
                    items.add(item);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    @Override
    public boolean addOrIncrementItem(int cartId, int itemId, BigDecimal unitPrice) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(UPSERT_CART_ITEM_SQL)) {
            ps.setInt(1, cartId);
            ps.setInt(2, itemId);
            ps.setBigDecimal(3, unitPrice);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateItemQuantity(int cartItemId, int userId, int quantity) {
        if (quantity <= 0) {
            return removeItem(cartItemId, userId);
        }
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(UPDATE_QTY_SQL)) {
            ps.setInt(1, quantity);
            ps.setInt(2, cartItemId);
            ps.setInt(3, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean removeItem(int cartItemId, int userId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(DELETE_ITEM_SQL)) {
            ps.setInt(1, cartItemId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean clearCart(int cartId, int userId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(CLEAR_CART_SQL)) {
            ps.setInt(1, cartId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public int getCartItemCount(int userId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(COUNT_USER_ITEMS_SQL)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("total_qty");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Cart extractCart(ResultSet rs) throws SQLException {
        Cart cart = new Cart();
        cart.setCartId(rs.getInt("cart_id"));
        cart.setUserId(rs.getInt("user_id"));
        cart.setRestaurantId(rs.getInt("restaurant_id"));
        cart.setRestaurantName(rs.getString("restaurant_name"));
        cart.setCartStatus(rs.getString("cart_status"));
        cart.setCreatedAt(rs.getTimestamp("created_at"));
        cart.setUpdatedAt(rs.getTimestamp("updated_at"));
        return cart;
    }
}
