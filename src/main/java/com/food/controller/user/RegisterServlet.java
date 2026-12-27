package com.food.controller.user;

import com.food.dao.UserDAO;
import com.food.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("username");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        User user = new User();
        user.setUsername(name);
        user.setEmail(email);
        user.setPassword(pass);

        UserDAO dao = new UserDAO();
        if (dao.registerUser(user)) {
            response.sendRedirect("user/login.jsp?msg=success");
        } else {
            response.sendRedirect("user/register.jsp?error=failed");
        }
    }
}