package com.food.controller;

import com.food.dao.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddFoodServlet")
public class AddFoodServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. GET DATA
        String name = request.getParameter("foodName");
        String priceStr = request.getParameter("foodPrice");
        String desc = request.getParameter("foodDesc");
        String image = request.getParameter("foodImage");
        String category = request.getParameter("foodCategory"); // NEW!

        // 2. PROCESS PRICE
        double price = 0.0;
        try {
            price = Double.parseDouble(priceStr);
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }

        // 3. SAVE TO DB
        try {
            Connection con = DBConnection.getConnection();

            // Updated SQL to include 'category'
            String sql = "INSERT INTO menu (name, price, description, image_url, category) VALUES (?, ?, ?, ?, ?)";

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setDouble(2, price);
            pst.setString(3, desc);
            pst.setString(4, image);
            pst.setString(5, category); // Save category

            pst.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 4. FINISH
        response.sendRedirect("admin/manage-food.jsp");
    }
}