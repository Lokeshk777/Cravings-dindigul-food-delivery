package servlets;

import dao.CartDao;
import dao.MenuDao;
import daoimplementation.CartDaoImplementation;
import daoimplementation.MenuDaoImplementation;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Cart;
import model.CartItem;
import model.MenuItem;

/**
 * Servlet managing multiple restaurant-specific carts.
 */
@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final int DEFAULT_USER_ID = 1;

    private transient CartDao cartDao;
    private transient MenuDao menuDao;

    @Override
    public void init() throws ServletException {
        cartDao = new CartDaoImplementation();
        menuDao = new MenuDaoImplementation();
    }

    private int getUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(true);
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            userId = DEFAULT_USER_ID;
            session.setAttribute("userId", userId);
        }
        return userId;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = getUserId(request);
        List<Cart> activeCarts = cartDao.getActiveCartsByUser(userId);

        Cart selectedCart = null;
        String restParam = request.getParameter("restaurantId");
        if (restParam != null && !restParam.isEmpty()) {
            try {
                int restId = Integer.parseInt(restParam);
                for (Cart c : activeCarts) {
                    if (c.getRestaurantId() == restId) {
                        selectedCart = c;
                        break;
                    }
                }
            } catch (NumberFormatException ignored) {
            }
        }
        if (selectedCart == null && !activeCarts.isEmpty()) {
            selectedCart = activeCarts.get(0);
        }

        List<CartItem> cartItems = null;
        BigDecimal cartTotal = BigDecimal.ZERO;
        if (selectedCart != null) {
            cartItems = cartDao.getCartItems(selectedCart.getCartId());
            for (CartItem item : cartItems) {
                cartTotal = cartTotal.add(item.getSubtotal());
            }
        }

        BigDecimal deliveryCharge = cartTotal.compareTo(BigDecimal.ZERO) > 0 ? new BigDecimal("30.00") : BigDecimal.ZERO;
        BigDecimal platformFee = cartTotal.compareTo(BigDecimal.ZERO) > 0 ? new BigDecimal("5.00") : BigDecimal.ZERO;
        BigDecimal discount = BigDecimal.ZERO;
        if (cartTotal.compareTo(new BigDecimal("250.00")) >= 0) {
            discount = cartTotal.multiply(new BigDecimal("0.10")).setScale(2, java.math.RoundingMode.HALF_UP);
            if (discount.compareTo(new BigDecimal("75.00")) > 0) {
                discount = new BigDecimal("75.00");
            }
        }
        BigDecimal grandTotal = cartTotal.add(deliveryCharge).add(platformFee).subtract(discount);
        int cartItemCount = cartDao.getCartItemCount(userId);

        request.setAttribute("activeCarts", activeCarts);
        request.setAttribute("selectedCart", selectedCart);
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", cartTotal);
        request.setAttribute("deliveryCharge", deliveryCharge);
        request.setAttribute("platformFee", platformFee);
        request.setAttribute("discount", discount);
        request.setAttribute("grandTotal", grandTotal);
        request.setAttribute("cartItemCount", cartItemCount);

        RequestDispatcher dispatcher = request.getRequestDispatcher("cart.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = getUserId(request);
        String action = request.getParameter("action");
        String restParam = request.getParameter("restaurantId");

        String returnTo = request.getParameter("returnTo");

        if ("add".equals(action)) {
            int restaurantId = Integer.parseInt(restParam);
            int itemId = Integer.parseInt(request.getParameter("itemId"));
            MenuItem menuItem = menuDao.getMenuItemById(itemId);
            if (menuItem != null && menuItem.isAvailable() && menuItem.getRestaurantId() == restaurantId) {
                Cart cart = cartDao.getActiveCart(userId, restaurantId);
                int cartId = (cart != null) ? cart.getCartId() : cartDao.createCart(userId, restaurantId);
                if (cartId > 0) {
                    cartDao.addOrIncrementItem(cartId, itemId, menuItem.getPrice());
                }
            }
            if ("menu".equals(returnTo)) {
                response.sendRedirect(request.getContextPath() + "/menu?restaurantId=" + restaurantId);
            } else {
                response.sendRedirect(request.getContextPath() + "/cart?restaurantId=" + restaurantId);
            }
            return;
        }

        if ("update".equals(action)) {
            int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            cartDao.updateItemQuantity(cartItemId, userId, quantity);
        } else if ("remove".equals(action)) {
            int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));
            cartDao.removeItem(cartItemId, userId);
        } else if ("clear".equals(action)) {
            int cartId = Integer.parseInt(request.getParameter("cartId"));
            cartDao.clearCart(cartId, userId);
        }

        if ("menu".equals(returnTo) && restParam != null && !restParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/menu?restaurantId=" + restParam);
            return;
        }
        String redirectUrl = request.getContextPath() + "/cart";
        if (restParam != null && !restParam.isEmpty()) {
            redirectUrl += "?restaurantId=" + restParam;
        }
        response.sendRedirect(redirectUrl);
    }
}
