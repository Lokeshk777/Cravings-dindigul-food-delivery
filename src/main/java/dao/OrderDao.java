package dao;

import java.math.BigDecimal;
import java.util.List;
import model.CartItem;
import model.Order;

/**
 * DAO interface for transactional order placement and retrieval.
 */
public interface OrderDao {

    int placeOrder(int userId, int restaurantId, int cartId, BigDecimal totalAmount,
                   String deliveryAddress, String paymentMethod, List<CartItem> items);

    Order getOrderById(int orderId);

    List<Order> getOrdersByUserId(int userId);
}
