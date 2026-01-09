package com.food.controller;

import com.food.dao.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String u = request.getParameter("username");
        String p = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            // Check if this user exists in DB
            String sql = "SELECT * FROM admin WHERE username=? AND password=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, u);
            pst.setString(2, p);

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // SUCCESS: Login verified!

                // 1. Create a "Session" (Like a VIP ticket)
                HttpSession session = request.getSession();
                session.setAttribute("adminUser", u); // Store their name

                // 2. Send them to the Dashboard
                response.sendRedirect("admin/admin-dashboard.jsp");

            } else {
                // FAILURE: Wrong password
                response.sendRedirect("admin/admin-login.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}