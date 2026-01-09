package com.food.controller;

import com.food.dao.UserDAO;
import com.food.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/user")
public class UserServlet extends HttpServlet {

    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("register".equals(action)) {
                registerUser(request, response);
            } else if ("login".equals(action)) {
                loginUser(request, response);
            } else {
                response.sendRedirect("gui/user/login.html");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void registerUser(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {

        String name = request.getParameter("username");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        User newUser = new User();
        newUser.setUsername(name);
        newUser.setEmail(email);
        newUser.setPassword(pass);

        userDAO.registerUser(newUser);
        response.sendRedirect("gui/user/login.html?status=registered");
    }

    private void loginUser(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {

        String email = request.getParameter("email");
        String pass = request.getParameter("password");

        User user = userDAO.checkLogin(email, pass);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            // Redirect based on role (Admin vs Customer)
            if ("admin".equals(user.getRole())) {
                response.sendRedirect("gui/admin/admin-dashboard.html");
            } else {
                response.sendRedirect("gui/user/menu.html");
            }
        } else {
            response.sendRedirect("gui/user/login.html?error=invalid");
        }
    }
}