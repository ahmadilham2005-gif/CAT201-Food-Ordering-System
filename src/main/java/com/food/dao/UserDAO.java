package com.food.dao;

import com.food.model.User;
import com.food.util.DBConnection;
import java.sql.*;

public class UserDAO {

    // REGISTER: Save a new user
    public void registerUser(User user) throws SQLException {
        String sql = "INSERT INTO users (username, email, password, role, is_first_time) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, user.getUsername());
            statement.setString(2, user.getEmail());
            statement.setString(3, user.getPassword());
            statement.setString(4, "customer"); // Default role
            statement.setBoolean(5, true);      // New users get the discount!

            statement.executeUpdate();
        }
    }

    // LOGIN: Check if user exists
    public User checkLogin(String email, String password) {
        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        User user = null;

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, email);
            statement.setString(2, password);
            ResultSet rs = statement.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setFirstTimeUser(rs.getBoolean("is_first_time"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
}