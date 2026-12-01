package daoimplementation;

import dao.RestaurantDao;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
import model.Restaurant;
import util.DBConnection;

/**
 * JDBC implementation of RestaurantDao.
 */
public class RestaurantDaoImplementation implements RestaurantDao {

    private static final String INSERT_SQL =
            "INSERT INTO restaurants (name, cuisine_type, delivery_time, address, admin_user_id, rating, is_active, image_url) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String SELECT_BY_ID_SQL =
            "SELECT * FROM restaurants WHERE restaurant_id = ?";

    private static final String UPDATE_SQL =
            "UPDATE restaurants SET name = ?, cuisine_type = ?, delivery_time = ?, address = ?, "
            + "admin_user_id = ?, rating = ?, is_active = ?, image_url = ? WHERE restaurant_id = ?";

    private static final String DELETE_SQL =
            "DELETE FROM restaurants WHERE restaurant_id = ?";

    private static final String SELECT_ALL_SQL =
            "SELECT * FROM restaurants ORDER BY restaurant_id ASC";

    private static final String SEARCH_SQL =
            "SELECT DISTINCT r.* FROM restaurants r "
            + "LEFT JOIN menu_items m ON r.restaurant_id = m.restaurant_id "
            + "WHERE r.name LIKE ? OR r.cuisine_type LIKE ? OR r.address LIKE ? OR m.item_name LIKE ? "
            + "ORDER BY r.restaurant_id ASC";

    @Override
    public boolean addRestaurant(Restaurant restaurant) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_SQL)) {
            bindRestaurantParams(ps, restaurant);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public Restaurant getRestaurant(int restaurantId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_BY_ID_SQL)) {
            ps.setInt(1, restaurantId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractRestaurantFromResultSet(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean updateRestaurant(Restaurant restaurant) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(UPDATE_SQL)) {
            bindRestaurantParams(ps, restaurant);
            ps.setInt(9, restaurant.getRestaurantId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteRestaurant(int restaurantId) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(DELETE_SQL)) {
            ps.setInt(1, restaurantId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Restaurant> getAllRestaurant() {
        List<Restaurant> restaurants = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ALL_SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                restaurants.add(extractRestaurantFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurants;
    }

    @Override
    public List<Restaurant> searchRestaurants(String query) {
        List<Restaurant> restaurants = new ArrayList<>();
        String pattern = "%" + query.trim() + "%";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SEARCH_SQL)) {
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            ps.setString(3, pattern);
            ps.setString(4, pattern);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    restaurants.add(extractRestaurantFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return restaurants;
    }

    @Override
    public Restaurant extractRestaurantFromResultSet(ResultSet rs) throws SQLException {
        Restaurant restaurant = new Restaurant();
        restaurant.setRestaurantId(rs.getInt("restaurant_id"));
        restaurant.setName(rs.getString("name"));
        restaurant.setCuisineType(rs.getString("cuisine_type"));
        restaurant.setDeliveryTime(rs.getString("delivery_time"));
        restaurant.setAddress(rs.getString("address"));

        int adminId = rs.getInt("admin_user_id");
        restaurant.setAdminUserId(rs.wasNull() ? null : adminId);

        BigDecimal rating = rs.getBigDecimal("rating");
        restaurant.setRating(rating);

        restaurant.setActive(rs.getBoolean("is_active"));
        restaurant.setImageUrl(rs.getString("image_url"));
        restaurant.setCreatedAt(rs.getTimestamp("created_at"));
        return restaurant;
    }

    private void bindRestaurantParams(PreparedStatement ps, Restaurant restaurant) throws SQLException {
        ps.setString(1, restaurant.getName());
        ps.setString(2, restaurant.getCuisineType());
        ps.setString(3, restaurant.getDeliveryTime());
        ps.setString(4, restaurant.getAddress());
        if (restaurant.getAdminUserId() != null) {
            ps.setInt(5, restaurant.getAdminUserId());
        } else {
            ps.setNull(5, Types.INTEGER);
        }
        if (restaurant.getRating() != null) {
            ps.setBigDecimal(6, restaurant.getRating());
        } else {
            ps.setNull(6, Types.DECIMAL);
        }
        ps.setBoolean(7, restaurant.isActive());
        ps.setString(8, restaurant.getImageUrl());
    }
}
