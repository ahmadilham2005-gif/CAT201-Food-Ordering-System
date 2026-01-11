package com.food;

import com.food.dao.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class TestDB {
    public static void main(String[] args) {

        // SQL query to test
        String query = "SELECT id, name, price FROM food_items";

        // Try-with-resources block automatically closes the connection
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query);
             ResultSet rs = pstmt.executeQuery()) {

            System.out.println("--- Food Menu ---");

            // Loop through the results
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                double price = rs.getDouble("price");

                System.out.println(id + ". " + name + " - RM" + price);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}