package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Reusable JDBC connection utility for the Cravings MySQL database.
 */
public class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/online_food_delivery_app?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "root";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("MySQL Connector/J driver not found on classpath.", e);
        }
    }

    private DBConnection() {
        // Utility class; prevent instantiation.
    }

    /**
     * Opens and returns a new Connection to online_food_delivery_app.
     *
     * @return active JDBC Connection
     * @throws SQLException if connection fails
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
}
