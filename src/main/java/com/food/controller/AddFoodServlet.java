package com.food.controller;

import com.food.dao.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
// Corrected to Jakarta for Tomcat 10 compatibility
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddFoodServlet")
public class AddFoodServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // 1. Get data from the manage-food.jsp form
        String name = request.getParameter("foodName");
        String priceStr = request.getParameter("foodPrice");
        String category = request.getParameter("foodCategory");
        String image = request.getParameter("foodImage");
        String desc = request.getParameter("foodDesc");

        try {
            Connection con = DBConnection.getConnection();
            // SQL matches your database columns: id, name, price, image, category, description
            String sql = "INSERT INTO menu (name, price, image, category, description) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(sql);

            pst.setString(1, name);
            pst.setDouble(2, Double.parseDouble(priceStr));
            pst.setString(3, image);
            pst.setString(4, category);
            pst.setString(5, desc);

            int rowCount = pst.executeUpdate();

            if (rowCount > 0) {
                // Success: Redirect back to the management page
                response.sendRedirect("gui/admin/manage-food.jsp?status=success");
            } else {
                response.sendRedirect("gui/admin/manage-food.jsp?status=failed");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("gui/admin/manage-food.jsp?status=error");
        }
    }
}