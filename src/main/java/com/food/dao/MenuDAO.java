package com.food.dao;

import com.food.model.Menu;
import com.food.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MenuDAO {

    public List<Menu> getAllMenu() {
        List<Menu> menuList = new ArrayList<>(); // The variable name is menuList
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM menu";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Menu m = new Menu();
                m.setId(rs.getInt("id"));
                m.setName(rs.getString("name"));
                m.setDescription(rs.getString("description"));
                m.setPrice(rs.getDouble("price"));
                m.setImage(rs.getString("image"));
                m.setCategory(rs.getString("category"));

                menuList.add(m); // MUST match the name at the top
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menuList; // MUST match the name at the top
    }
}