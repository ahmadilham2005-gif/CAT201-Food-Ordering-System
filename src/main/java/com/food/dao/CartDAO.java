package com.food.dao;

import com.food.model.Cart;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    public List<Cart> getCartByUser(int userId) {
        List<Cart> list = new ArrayList<>();
        // JOIN bridges the cart and food_items tables to get display details
        String sql = "SELECT cart.id, cart.quantity, food_items.name, food_items.price, food_items.image_url " +
                "FROM cart INNER JOIN food_items ON cart.food_id = food_items.id WHERE cart.user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, userId);
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Cart cart = new Cart();
                    cart.setCartId(rs.getInt("id"));
                    cart.setQuantity(rs.getInt("quantity"));
                    cart.setName(rs.getString("name"));
                    cart.setPrice(rs.getDouble("price"));
                    cart.setImage(rs.getString("image_url"));
                    list.add(cart);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean addToCart(int userId, int foodId) {
        String checkSql = "SELECT id, quantity FROM cart WHERE user_id=? AND food_id=?";
        // Use try-with-resources to ensure the connection ALWAYS closes
        try (Connection con = DBConnection.getConnection()) {

            // CRITICAL: Force the database to save the data immediately
            con.setAutoCommit(true);

            PreparedStatement checkPst = con.prepareStatement(checkSql);
            checkPst.setInt(1, userId);
            checkPst.setInt(2, foodId);

            try (ResultSet rs = checkPst.executeQuery()) {
                if (rs.next()) {
                    String update = "UPDATE cart SET quantity = quantity + 1 WHERE id = ?";
                    try (PreparedStatement upPst = con.prepareStatement(update)) {
                        upPst.setInt(1, rs.getInt("id"));
                        return upPst.executeUpdate() > 0;
                    }
                } else {
                    String insert = "INSERT INTO cart (user_id, food_id, quantity) VALUES (?, ?, 1)";
                    try (PreparedStatement inPst = con.prepareStatement(insert)) {
                        inPst.setInt(1, userId);
                        inPst.setInt(2, foodId);
                        int result = inPst.executeUpdate();
                        System.out.println("DEBUG: Insert Result Code: " + result); // Should be 1
                        return result > 0;
                    }
                }
            }
        } catch (SQLException e) {
            System.err.println("SQL ERROR in addToCart: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * UPDATED: Handles the 'inc' and 'dec' buttons in your CartServlet
     */
    public void updateQuantity(int cartId, int amount) {
        String sql = "UPDATE cart SET quantity = quantity + ? WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, amount);
            pst.setInt(2, cartId);
            pst.executeUpdate();

            // Auto-remove item if quantity reaches 0
            String deleteEmpty = "DELETE FROM cart WHERE quantity <= 0";
            try (Statement st = con.createStatement()) {
                st.executeUpdate(deleteEmpty);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * UPDATED: Handles the 'remove' button in your CartServlet
     */
    public void removeFromCart(int cartId) {
        String sql = "DELETE FROM cart WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, cartId);
            pst.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}