package com.food.controller;

import com.food.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        UserDAO dao = new UserDAO();
        boolean isRegistered = dao.registerUser(name, email, pass);

        if (isRegistered) {
            // Success: Go to login and show success message
            response.sendRedirect(request.getContextPath() + "/gui/user/login.jsp?status=reg_success");
        } else {
            // Failure: Stay on register page
            response.sendRedirect(request.getContextPath() + "/gui/user/register.jsp?error=failed");
        }
    }
}