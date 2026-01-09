package com.food.controller;

import com.food.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.food.model.User;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addToCart(request, response);
        } else if ("remove".equals(action)) {
            // We will add this later
        }
    }

    private void addToCart(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        // 1. Get the current logged-in user
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        // If user is not logged in, force them to login
        if (user == null) {
            response.sendRedirect("gui/user/login.html");
            return;
        }

        // 2. Get the Food ID from the button click
        int foodId = Integer.parseInt(request.getParameter("foodId"));
        int userId = user.getId(); // Assuming your User class has a getId() method

        // 3. Save to Database
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO cart (user_id, food_id, quantity) VALUES (?, ?, 1)";
            PreparedStatement req = con.prepareStatement(sql);
            req.setInt(1, userId);
            req.setInt(2, foodId);
            req.executeUpdate();

            // Success! Go back to menu with a success message
            response.sendRedirect("gui/user/menu.html?status=added");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("gui/user/menu.html?error=db_error");
        }
    }
}