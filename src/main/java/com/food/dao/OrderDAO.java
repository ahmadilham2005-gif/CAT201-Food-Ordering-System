package com.food.dao;

import com.food.model.Cart;
import java.sql.*;
import java.util.List;

public class OrderDAO {

    // Used by CheckoutServlet
    public boolean placeOrder(int userId, String username, List<Cart> items) {
        boolean success = false;
        String orderSql = "INSERT INTO orders (customer_name, food_name, quantity, total_price, status) VALUES (?, ?, ?, ?, 'Pending')";
        String clearCartSql = "DELETE FROM cart WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false); // Start Transaction

            try (PreparedStatement pstOrder = con.prepareStatement(orderSql);
                 PreparedStatement pstClear = con.prepareStatement(clearCartSql)) {

                for (Cart item : items) {
                    pstOrder.setString(1, username);
                    pstOrder.setString(2, item.getName());
                    pstOrder.setInt(3, item.getQuantity());
                    pstOrder.setDouble(4, (item.getPrice() * item.getQuantity()));
                    pstOrder.addBatch();
                }
                pstOrder.executeBatch();

                pstClear.setInt(1, userId);
                pstClear.executeUpdate();

                con.commit(); // Save both actions
                success = true;
            } catch (SQLException e) {
                con.rollback(); // Undo if anything fails
                e.printStackTrace();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return success;
    }

    // Used by UpdateOrderServlet
    public boolean updateOrderStatus(int id, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, status);
            pst.setInt(2, id);
            return pst.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}