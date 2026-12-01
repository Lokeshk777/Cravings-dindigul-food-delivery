package servlets;

import dao.CartDao;
import daoimplementation.CartDaoImplementation;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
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
import model.User;

/**
 * Servlet for Checkout. Enforces login before allowing checkout.
 */
@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private transient CartDao cartDao;

    @Override
    public void init() throws ServletException {
        cartDao = new CartDaoImplementation();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User loggedInUser = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        String cartIdParam = request.getParameter("cartId");
        String paymentMethod = request.getParameter("paymentMethod");

        // Auth gate: redirect to login if user is not logged in
        if (loggedInUser == null) {
            String loginUrl = request.getContextPath() + "/login?redirect=checkout";
            if (cartIdParam != null && !cartIdParam.isEmpty()) {
                loginUrl += "&cartId=" + cartIdParam;
            }
            if (paymentMethod != null && !paymentMethod.isEmpty()) {
                loginUrl += "&paymentMethod=" + java.net.URLEncoder.encode(paymentMethod, "UTF-8");
            }
            response.sendRedirect(loginUrl);
            return;
        }

        // Load active carts (check both loggedInUser.getUserId() and default guest cart 1)
        List<Cart> activeCarts = cartDao.getActiveCartsByUser(loggedInUser.getUserId());
        if (activeCarts.isEmpty()) {
            activeCarts = cartDao.getActiveCartsByUser(1);
        }

        Cart selectedCart = null;
        if (cartIdParam != null && !cartIdParam.isEmpty()) {
            try {
                int cid = Integer.parseInt(cartIdParam);
                for (Cart c : activeCarts) {
                    if (c.getCartId() == cid) {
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

        if (selectedCart == null) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        List<CartItem> cartItems = cartDao.getCartItems(selectedCart.getCartId());
        if (cartItems.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        BigDecimal itemTotal = BigDecimal.ZERO;
        for (CartItem item : cartItems) {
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

        if (paymentMethod == null || paymentMethod.trim().isEmpty()) {
            paymentMethod = "Cash on Delivery";
        }

        request.setAttribute("selectedCart", selectedCart);
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("itemTotal", itemTotal);
        request.setAttribute("deliveryCharge", deliveryCharge);
        request.setAttribute("platformFee", platformFee);
        request.setAttribute("discount", discount);
        request.setAttribute("grandTotal", grandTotal);
        request.setAttribute("paymentMethod", paymentMethod);

        RequestDispatcher dispatcher = request.getRequestDispatcher("checkout.jsp");
        dispatcher.forward(request, response);
    }
}
