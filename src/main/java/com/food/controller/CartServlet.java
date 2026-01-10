package com.food.controller;

import com.food.dao.CartDAO;
import com.food.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");
        CartDAO dao = new CartDAO();

        // 1. Security Check
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/gui/user/login.jsp");
            return;
        }

        // 2. Handle Actions
        // Inside your "add" if-statement
        if ("add".equals(action)) {
            int foodId = Integer.parseInt(request.getParameter("foodId"));

            // Suggestion: Ensure your DAO's addToCart method pulls the current price
            // from the 'menu' table so the 'cart' table isn't empty on price.
            dao.addToCart(user.getId(), foodId);

            response.sendRedirect(request.getContextPath() + "/gui/user/menu.jsp?status=added");
        }else if ("remove".equals(action)) {
            int cartId = Integer.parseInt(request.getParameter("cartId"));
            dao.removeCartItem(cartId);
            response.sendRedirect(request.getContextPath() + "/gui/user/cart.jsp");

        } else if ("checkout".equals(action)) {
            // 1. SAVE the order to history first
            boolean saveSuccess = dao.saveOrder(user.getId());

            if (saveSuccess) {
                // 2. ONLY if save was successful, clear the cart
                dao.clearCart(user.getId());
                response.sendRedirect(request.getContextPath() + "/gui/user/order-success.jsp");
            } else {
                // If save failed (maybe cart was empty), show error
                response.sendRedirect(request.getContextPath() + "/gui/user/cart.jsp?status=error");
            }
        }
    }
}