package servlets;

import dao.RestaurantDao;
import daoimplementation.RestaurantDaoImplementation;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Restaurant;

/**
 * Servlet responsible for retrieving Dindigul restaurants from MySQL
 * and forwarding them to restaurant.jsp.
 */
@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private transient RestaurantDao restaurantDao;

    @Override
    public void init() throws ServletException {
        restaurantDao = new RestaurantDaoImplementation();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String q = request.getParameter("q");
        List<Restaurant> allRestaurants;
        if (q != null && !q.trim().isEmpty()) {
            allRestaurants = restaurantDao.searchRestaurants(q);
            request.setAttribute("searchQuery", q.trim());
        } else {
            allRestaurants = restaurantDao.getAllRestaurant();
        }
        request.setAttribute("allRestaurants", allRestaurants);
        RequestDispatcher dispatcher = request.getRequestDispatcher("restaurant.jsp");
        dispatcher.forward(request, response);
    }
}
