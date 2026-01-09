package com.food.dao;

import com.food.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import com.food.model.Cart;
import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;

public class CartDAO {

    public void addToCart(int userId, int foodId) {
        // We check if item exists; if yes, update quantity. If no, insert new.
        String sql = "INSERT INTO cart (user_id, food_id, quantity) VALUES (?, ?, 1) " +
                "ON DUPLICATE KEY UPDATE quantity = quantity + 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            ps.executeUpdate();
            System.out.println("DEBUG: Item added to database for User: " + userId + " Food: " + foodId);

        } catch (Exception e) {
            System.out.println("🚨 DAO ERROR:");
            e.printStackTrace();
        }
    }
    // NEW METHOD: Get all items in the cart for a specific user
    public List<Cart> getCartByUser(int userId) {
        List<Cart> list = new ArrayList<>();
        // Pull ID and Qty from cart, and Name, Image, Price from menu
        String sql = "SELECT c.id, c.quantity, m.name, m.image, m.price " +
                "FROM cart c JOIN menu m ON c.food_id = m.id " +
                "WHERE c.user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Cart c = new Cart();
                c.setId(rs.getInt("id"));
                c.setQuantity(rs.getInt("quantity"));
                c.setFoodName(rs.getString("name"));
                c.setFoodImage(rs.getString("image"));
                c.setPrice(rs.getDouble("price")); // Pulling price from Menu table!
                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    // NEW METHOD: Remove an item from the cart
    public boolean removeCartItem(int cartId) {
        boolean f = false;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM cart WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, cartId);

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
    // NEW METHOD: Clear the entire cart for a user (Checkout)
    public boolean clearCart(int userId) {
        boolean f = false;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM cart WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            int i = ps.executeUpdate();
            if (i > 0) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
}