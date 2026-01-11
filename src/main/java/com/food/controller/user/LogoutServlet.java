package com.food.controller.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if(request.getSession().getAttribute("auth") != null) {
            request.getSession().removeAttribute("auth"); // Remove user from session
            request.getSession().invalidate(); // Destroy session
            response.sendRedirect("user/login.jsp");
        } else {
            response.sendRedirect("index.jsp");
        }
    }
}