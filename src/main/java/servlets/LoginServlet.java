package servlets;

import dao.UserDao;
import daoimplementation.UserDaoImplementation;
import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;

/**
 * Servlet handling user login and redirect back to checkout.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private transient UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImplementation();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String redirect = request.getParameter("redirect");
        String cartId = request.getParameter("cartId");
        String paymentMethod = request.getParameter("paymentMethod");

        User user = userDao.loginUser(email, password);
        if (user == null) {
            request.setAttribute("error", "Invalid email or password. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("loggedInUser", user);
        session.setAttribute("userId", user.getUserId());

        if ("checkout".equals(redirect)) {
            String url = request.getContextPath() + "/checkout";
            if (cartId != null && !cartId.isEmpty()) {
                url += "?cartId=" + cartId;
                if (paymentMethod != null && !paymentMethod.isEmpty()) {
                    url += "&paymentMethod=" + java.net.URLEncoder.encode(paymentMethod, "UTF-8");
                }
            }
            response.sendRedirect(url);
            return;
        }
        response.sendRedirect(request.getContextPath() + "/restaurants");
    }
}
