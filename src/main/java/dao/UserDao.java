package dao;

import model.User;

/**
 * DAO interface for user registration and authentication.
 */
public interface UserDao {

    int registerUser(User user);

    User loginUser(String email, String password);

    boolean emailExists(String email);
}
