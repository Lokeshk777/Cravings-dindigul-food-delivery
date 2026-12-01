package dao;

import java.math.BigDecimal;
import java.util.List;
import model.Cart;
import model.CartItem;

/**
 * DAO interface for managing multiple restaurant-specific carts.
 */
public interface CartDao {

    Cart getActiveCart(int userId, int restaurantId);

    int createCart(int userId, int restaurantId);

    List<Cart> getActiveCartsByUser(int userId);

    List<CartItem> getCartItems(int cartId);

    boolean addOrIncrementItem(int cartId, int itemId, BigDecimal unitPrice);

    boolean updateItemQuantity(int cartItemId, int userId, int quantity);

    boolean removeItem(int cartItemId, int userId);

    boolean clearCart(int cartId, int userId);

    int getCartItemCount(int userId);
}
