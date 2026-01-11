package com.food.controller;

import com.food.dao.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdateFoodServlet")
public class UpdateFoodServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("foodId");
        String name = request.getParameter("foodName");
        String price = request.getParameter("foodPrice");
        String category = request.getParameter("foodCategory");
        String image = request.getParameter("foodImage");
        String desc = request.getParameter("foodDesc");

        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE menu SET name=?, price=?, image=?, category=?, description=? WHERE id=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setDouble(2, Double.parseDouble(price));
            pst.setString(3, image);
            pst.setString(4, category);
            pst.setString(5, desc);
            pst.setInt(6, Integer.parseInt(id));

            pst.executeUpdate();
            con.close();
            response.sendRedirect("gui/admin/manage-food.jsp?update=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("gui/admin/manage-food.jsp?update=error");
        }
    }
}