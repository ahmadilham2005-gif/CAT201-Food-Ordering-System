package com.food.controller.user;

import com.food.dao.CartDAO;
import com.food.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User auth = (User) session.getAttribute("auth");

        if (auth == null) {
            response.sendRedirect(request.getContextPath() + "/user/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String idParam = request.getParameter("id");

        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/user/menu.jsp");
            return;
        }

        int id = Integer.parseInt(idParam);
        CartDAO dao = new CartDAO();

        if ("add".equals(action)) {
            dao.addToCart(auth.getId(), id);
            response.sendRedirect(request.getContextPath() + "/user/cart.jsp?msg=added");
        }
        else if ("inc".equals(action)) {
            dao.updateQuantity(id, 1); // Increments cart quantity
            response.sendRedirect(request.getContextPath() + "/user/cart.jsp");
        }
        else if ("dec".equals(action)) {
            dao.updateQuantity(id, -1); // Decrements cart quantity
            response.sendRedirect(request.getContextPath() + "/user/cart.jsp");
        }
        else if ("remove".equals(action)) {
            dao.removeFromCart(id);
            response.sendRedirect(request.getContextPath() + "/user/cart.jsp?msg=removed");
        }
    }
}