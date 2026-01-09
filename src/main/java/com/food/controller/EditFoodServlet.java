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

@WebServlet("/EditFoodServlet")
public class EditFoodServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1. GET DATA FROM THE FORM
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            double price = Double.parseDouble(request.getParameter("price"));
            String desc = request.getParameter("desc");
            String image = request.getParameter("image");

            // 2. UPDATE THE DATABASE
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE menu SET name=?, price=?, description=?, image_url=? WHERE id=?";

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setDouble(2, price);
            pst.setString(3, desc);
            pst.setString(4, image);
            pst.setInt(5, id); // The WHERE clause

            pst.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 3. GO BACK TO LIST
        response.sendRedirect("admin/manage-food.jsp");
    }
}
