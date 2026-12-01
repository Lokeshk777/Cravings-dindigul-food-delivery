package servlets;

import dao.CartDao;
import dao.MenuDao;
import dao.RestaurantDao;
import daoimplementation.CartDaoImplementation;
import daoimplementation.MenuDaoImplementation;
import daoimplementation.RestaurantDaoImplementation;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Cart;
import model.CartItem;
import model.MenuCategory;
import model.MenuItem;
import model.Restaurant;

/**
 * Servlet that loads a specific restaurant's menu categories and items.
 */
@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private transient RestaurantDao restaurantDao;
    private transient MenuDao menuDao;
    private transient CartDao cartDao;

    @Override
    public void init() throws ServletException {
        restaurantDao = new RestaurantDaoImplementation();
        menuDao = new MenuDaoImplementation();
        cartDao = new CartDaoImplementation();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("restaurantId");
        int restaurantId;
        try {
            restaurantId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/restaurants");
            return;
        }

        Restaurant restaurant = restaurantDao.getRestaurant(restaurantId);
        if (restaurant == null) {
            response.sendRedirect(request.getContextPath() + "/restaurants");
            return;
        }

        List<MenuCategory> categories = menuDao.getCategoriesByRestaurant(restaurantId);
        List<MenuItem> menuItems = menuDao.getMenuItemsByRestaurant(restaurantId);

        HttpSession session = request.getSession(true);
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            userId = 1;
            session.setAttribute("userId", userId);
        }

        Map<Integer, CartItem> cartItemMap = new HashMap<>();
        Cart activeCart = cartDao.getActiveCart(userId, restaurantId);
        if (activeCart != null) {
            for (CartItem ci : cartDao.getCartItems(activeCart.getCartId())) {
                cartItemMap.put(ci.getItemId(), ci);
            }
        }

        request.setAttribute("restaurant", restaurant);
        request.setAttribute("categories", categories);
        request.setAttribute("menuItems", menuItems);
        request.setAttribute("cartItemMap", cartItemMap);

        RequestDispatcher dispatcher = request.getRequestDispatcher("menu.jsp");
        dispatcher.forward(request, response);
    }
}
