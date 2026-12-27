package com.food.controller.user;

import com.food.dao.CartDAO;
import com.food.dao.OrderDAO;
import com.food.model.Cart;
import com.food.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    // If they try to access checkout via URL (GET), just send them to the cart page
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/user/cart.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User auth = (User) session.getAttribute("auth");

        if (auth == null) {
            response.sendRedirect(request.getContextPath() + "/user/login.jsp");
            return;
        }

        CartDAO cartDao = new CartDAO();
        List<Cart> cartItems = cartDao.getCartByUser(auth.getId());

        if (cartItems != null && !cartItems.isEmpty()) {
            OrderDAO orderDao = new OrderDAO();

            // 1. Save items to the 'orders' table
            // 2. If successful, 'placeOrder' should internally call cartDao.clearCart(auth.getId())
            boolean success = orderDao.placeOrder(auth.getId(), auth.getUsername(), cartItems);

            if (success) {
                // Clear the session total if you're tracking it there
                response.sendRedirect(request.getContextPath() + "/user/order-success.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/user/cart.jsp?error=checkout_failed");
            }
        } else {
            // Can't checkout with an empty cart
            response.sendRedirect(request.getContextPath() + "/user/menu.jsp");
        }
    }
}