package db;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    // database/UserDAO.java

    // Modified: Returns user_id if successful, or -1 if failed
    public static int login(String email, String password) {
        String sql = "SELECT user_id FROM Users WHERE email = ? AND password_hash = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("user_id"); // ✅ Return the actual ID (e.g., 1)
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return -1; // ❌ Return -1 if login failed
    }
}