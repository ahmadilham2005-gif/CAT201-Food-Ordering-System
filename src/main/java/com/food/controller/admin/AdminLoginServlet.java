package com.food.controller.admin;

import com.food.dao.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    // If a user tries to access this servlet via URL (GET), send them to the login page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String uName = request.getParameter("username");
        String uPass = request.getParameter("password");

        // Use try-with-resources to ensure connection is always closed
        try (Connection conn = DBConnection.getConnection()) {

            // Query for admin role
            String sql = "SELECT username FROM users WHERE username = ? AND password = ? AND role = 'admin'";

            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, uName);
                pstmt.setString(2, uPass);

                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        // 1. Success: Initialize Session
                        HttpSession session = request.getSession();
                        session.setAttribute("adminObj", uName);

                        // Redirect to the dashboard using absolute path
                        response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp");
                    } else {
                        // 2. Failure: Invalid Credentials
                        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp?error=invalid");
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            // 3. Error: Database Connection/Query issues
            response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp?error=db_error");
        }
    }
}