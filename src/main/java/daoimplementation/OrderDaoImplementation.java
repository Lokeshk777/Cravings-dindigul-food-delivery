package daoimplementation;

import dao.OrderDao;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.CartItem;
import model.Order;
import model.OrderItem;
import util.DBConnection;

/**
 * JDBC implementation of OrderDao using database transactions.
 */
public class OrderDaoImplementation implements OrderDao {

    private static final String INSERT_ORDER_SQL =
            "INSERT INTO orders (user_id, restaurant_id, cart_id, total_amount, delivery_address, order_status) "
            + "VALUES (?, ?, ?, ?, ?, 'Order Placed')";

    private static final String INSERT_ORDER_ITEM_SQL =
            "INSERT INTO order_items (order_id, item_id, item_name, quantity, unit_price, subtotal) "
            + "VALUES (?, ?, ?, ?, ?, ?)";

    private static final String INSERT_PAYMENT_SQL =
            "INSERT INTO payments (order_id, payment_method, payment_status) VALUES (?, ?, ?)";

    private static final String MARK_CART_CHECKED_OUT_SQL =
            "UPDATE carts SET cart_status = 'CHECKED_OUT' WHERE cart_id = ?";

    private static final String SELECT_ORDER_SQL =
            "SELECT o.*, r.name AS restaurant_name FROM orders o "
            + "JOIN restaurants r ON o.restaurant_id = r.restaurant_id WHERE o.order_id = ?";

    private static final String SELECT_ORDERS_BY_USER_SQL =
            "SELECT o.*, r.name AS restaurant_name FROM orders o "
            + "JOIN restaurants r ON o.restaurant_id = r.restaurant_id "
            + "WHERE o.user_id = ? ORDER BY o.order_date DESC";

    private static final String SELECT_ORDER_ITEMS_SQL =
            "SELECT * FROM order_items WHERE order_id = ? ORDER BY order_item_id ASC";

    @Override
    public int placeOrder(int userId, int restaurantId, int cartId, BigDecimal totalAmount,
                          String deliveryAddress, String paymentMethod, List<CartItem> items) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            int orderId = -1;
            try (PreparedStatement psOrder = conn.prepareStatement(INSERT_ORDER_SQL, Statement.RETURN_GENERATED_KEYS)) {
                psOrder.setInt(1, userId);
                psOrder.setInt(2, restaurantId);
                psOrder.setInt(3, cartId);
                psOrder.setBigDecimal(4, totalAmount);
                psOrder.setString(5, deliveryAddress);
                psOrder.executeUpdate();
                try (ResultSet keys = psOrder.getGeneratedKeys()) {
                    if (keys.next()) {
                        orderId = keys.getInt(1);
                    }
                }
            }

            if (orderId <= 0) {
                conn.rollback();
                return -1;
            }

            try (PreparedStatement psItem = conn.prepareStatement(INSERT_ORDER_ITEM_SQL)) {
                for (CartItem item : items) {
                    psItem.setInt(1, orderId);
                    psItem.setInt(2, item.getItemId());
                    psItem.setString(3, item.getItemName());
                    psItem.setInt(4, item.getQuantity());
                    psItem.setBigDecimal(5, item.getUnitPrice());
                    psItem.setBigDecimal(6, item.getSubtotal());
                    psItem.addBatch();
                }
                psItem.executeBatch();
            }

            String payStatus = "Cash on Delivery".equalsIgnoreCase(paymentMethod) ? "Pending (COD)" : "Initiated (Demo)";
            try (PreparedStatement psPay = conn.prepareStatement(INSERT_PAYMENT_SQL)) {
                psPay.setInt(1, orderId);
                psPay.setString(2, paymentMethod);
                psPay.setString(3, payStatus);
                psPay.executeUpdate();
            }

            try (PreparedStatement psCart = conn.prepareStatement(MARK_CART_CHECKED_OUT_SQL)) {
                psCart.setInt(1, cartId);
                psCart.executeUpdate();
            }

            conn.commit();
            return orderId;
        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return -1;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    @Override
    public Order getOrderById(int orderId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ORDER_SQL)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order o = new Order();
                    o.setOrderId(rs.getInt("order_id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setRestaurantId(rs.getInt("restaurant_id"));
                    o.setRestaurantName(rs.getString("restaurant_name"));
                    o.setCartId(rs.getInt("cart_id"));
                    o.setTotalAmount(rs.getBigDecimal("total_amount"));
                    o.setDeliveryAddress(rs.getString("delivery_address"));
                    o.setOrderStatus(rs.getString("order_status"));
                    o.setOrderDate(rs.getTimestamp("order_date"));
                    return o;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ORDERS_BY_USER_SQL)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setOrderId(rs.getInt("order_id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setRestaurantId(rs.getInt("restaurant_id"));
                    o.setRestaurantName(rs.getString("restaurant_name"));
                    o.setCartId(rs.getInt("cart_id"));
                    o.setTotalAmount(rs.getBigDecimal("total_amount"));
                    o.setDeliveryAddress(rs.getString("delivery_address"));
                    o.setOrderStatus(rs.getString("order_status"));
                    o.setOrderDate(rs.getTimestamp("order_date"));
                    o.setItems(getOrderItems(conn, o.getOrderId()));
                    orders.add(o);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    private List<OrderItem> getOrderItems(Connection conn, int orderId) throws SQLException {
        List<OrderItem> items = new ArrayList<>();
        try (PreparedStatement ps = conn.prepareStatement(SELECT_ORDER_ITEMS_SQL)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem oi = new OrderItem();
                    oi.setOrderItemId(rs.getInt("order_item_id"));
                    oi.setOrderId(rs.getInt("order_id"));
                    oi.setItemId(rs.getInt("item_id"));
                    oi.setItemName(rs.getString("item_name"));
                    oi.setQuantity(rs.getInt("quantity"));
                    oi.setUnitPrice(rs.getBigDecimal("unit_price"));
                    oi.setSubtotal(rs.getBigDecimal("subtotal"));
                    items.add(oi);
                }
            }
        }
        return items;
    }
}
