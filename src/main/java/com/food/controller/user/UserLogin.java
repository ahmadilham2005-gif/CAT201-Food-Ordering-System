package com.food.controller.user;

import com.food.dao.UserDAO;
import com.food.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/user-login")
public class UserLogin extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(email, pass);

        HttpSession session = request.getSession();

        if (user != null) {
            // "auth" is the key we use in menu.jsp and cart.jsp to check login status
            session.setAttribute("auth", user);
            response.sendRedirect("user/menu.jsp");
        } else {
            response.sendRedirect("user/login.jsp?error=invalid");
        }
    }
}