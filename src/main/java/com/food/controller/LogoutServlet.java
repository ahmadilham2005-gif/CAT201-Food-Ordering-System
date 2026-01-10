package com.food.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Get the current session
        HttpSession session = request.getSession();

        // Remove the user object and destroy the session
        session.removeAttribute("currentUser");
        session.invalidate();

        // Redirect back to login page with a logout message
        response.sendRedirect(request.getContextPath() + "/gui/user/login.jsp?status=logout");
    }
}