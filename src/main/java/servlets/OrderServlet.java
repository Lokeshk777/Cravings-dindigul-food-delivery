package servlets;

import dao.CartDao;
import dao.OrderDao;
import daoimplementation.CartDaoImplementation;
import daoimplementation.OrderDaoImplementation;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.CartItem;
import model.Order;
import model.User;

/**
 * Servlet handling transactional order placement and confirmation.
 */
@WebServlet("/place-order")
public class OrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private transient CartDao cartDao;
    private transient OrderDao orderDao;

    @Override
    public void init() throws ServletException {
        cartDao = new CartDaoImplementation();
        orderDao = new OrderDaoImplementation();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User loggedInUser = (session != null) ? (User) session.getAttribute("loggedInUser") : null;
        if (loggedInUser == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=checkout");
            return;
        }

        int cartId = Integer.parseInt(request.getParameter("cartId"));
        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
        String paymentMethod = request.getParameter("paymentMethod");

        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String houseNo = request.getParameter("houseNo");
        String street = request.getParameter("street");
        String landmark = request.getParameter("landmark");
        String city = request.getParameter("city");
        String pincode = request.getParameter("pincode");

        String deliveryAddress = String.format("%s (%s), %s, %s, Near %s, %s - %s",
                fullName, phone, houseNo, street, landmark, city, pincode);

        List<CartItem> items = cartDao.getCartItems(cartId);
        if (items.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        BigDecimal itemTotal = BigDecimal.ZERO;
        for (CartItem item : items) {
            itemTotal = itemTotal.add(item.getSubtotal());
        }
        BigDecimal deliveryCharge = new BigDecimal("30.00");
        BigDecimal platformFee = new BigDecimal("5.00");
        BigDecimal discount = BigDecimal.ZERO;
        if (itemTotal.compareTo(new BigDecimal("250.00")) >= 0) {
            discount = itemTotal.multiply(new BigDecimal("0.10")).setScale(2, RoundingMode.HALF_UP);
            if (discount.compareTo(new BigDecimal("75.00")) > 0) {
                discount = new BigDecimal("75.00");
            }
        }
        BigDecimal grandTotal = itemTotal.add(deliveryCharge).add(platformFee).subtract(discount);

        int orderId = orderDao.placeOrder(
                loggedInUser.getUserId(), restaurantId, cartId,
                grandTotal, deliveryAddress, paymentMethod, items);

        if (orderId > 0) {
            response.sendRedirect(request.getContextPath() + "/place-order?orderId=" + orderId);
        } else {
            response.sendRedirect(request.getContextPath() + "/checkout?cartId=" + cartId);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("orderId");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/restaurants");
            return;
        }
        int orderId = Integer.parseInt(idParam);
        Order order = orderDao.getOrderById(orderId);
        request.setAttribute("order", order);
        request.getRequestDispatcher("order-confirmation.jsp").forward(request, response);
    }
}
