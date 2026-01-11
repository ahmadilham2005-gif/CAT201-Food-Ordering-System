package com.food.dao;

import com.food.model.Menu;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MenuDAO {

    public List<Menu> getAllMenu() {
        List<Menu> list = new ArrayList<>();
        // Querying the standardized table name
        String sql = "SELECT * FROM food_items";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                Menu m = new Menu();
                // 1. Set the ID (Crucial for the "Add to Cart" functionality)
                m.setId(rs.getInt("id"));

                // 2. Set Basic Info
                m.setName(rs.getString("name"));
                m.setPrice(rs.getDouble("price"));
                m.setDescription(rs.getString("description"));

                // 3. Set Category (Ensures badges in menu.jsp work)
                m.setCategory(rs.getString("category"));

                // 4. Set Image (Mapped to image_url in MySQL)
                m.setImage(rs.getString("image_url"));

                list.add(m);
            }
        } catch (SQLException e) {
            // This will tell you exactly which column name is wrong in your IDE console
            System.out.println("MenuDAO Error: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }
}