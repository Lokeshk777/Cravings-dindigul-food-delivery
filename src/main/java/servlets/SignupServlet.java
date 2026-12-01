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
 * Servlet handling new user registration.
 */
@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private transient UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImplementation();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("signup.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String redirect = request.getParameter("redirect");
        String cartId = request.getParameter("cartId");
        String paymentMethod = request.getParameter("paymentMethod");

        if (userDao.emailExists(email)) {
            request.setAttribute("error", "An account with this email already exists. Please log in.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPasswordHash(password);

        int newId = userDao.registerUser(user);
        if (newId <= 0) {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        user.setUserId(newId);
        HttpSession session = request.getSession(true);
        session.setAttribute("loggedInUser", user);
        session.setAttribute("userId", newId);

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
