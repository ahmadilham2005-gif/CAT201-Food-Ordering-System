package com.food.dao;

import com.food.model.User;
import com.food.util.DBConnection;
import java.sql.*;

public class UserDAO {
    public User loginUser(String email, String password) {
        User user = null;
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) return null; // Safety check

            String query = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            // Inside UserDAO loginUser method
            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username")); // Use setUsername here
                user.setEmail(rs.getString("email"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
    public boolean registerUser(String name, String email, String password) {
        boolean success = false;
        try (Connection con = DBConnection.getConnection()) {
            // We changed 'name' to 'username' here to match your DB screenshot!
            String query = "INSERT INTO users (username, email, password) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int result = ps.executeUpdate();
            if (result > 0) {
                success = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return success;
    }
}