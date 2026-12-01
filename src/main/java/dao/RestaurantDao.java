package dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import model.Restaurant;

/**
 * DAO interface for Restaurant database operations.
 */
public interface RestaurantDao {

    boolean addRestaurant(Restaurant restaurant);

    Restaurant getRestaurant(int restaurantId);

    boolean updateRestaurant(Restaurant restaurant);

    boolean deleteRestaurant(int restaurantId);

    List<Restaurant> getAllRestaurant();

    List<Restaurant> searchRestaurants(String query);

    Restaurant extractRestaurantFromResultSet(ResultSet rs) throws SQLException;
}
