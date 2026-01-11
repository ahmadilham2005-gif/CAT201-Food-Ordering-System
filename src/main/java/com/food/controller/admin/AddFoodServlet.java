package com.food.controller.admin;

import com.food.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddFoodServlet")
public class AddFoodServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("foodName");
        double price = Double.parseDouble(request.getParameter("price"));
        String desc = request.getParameter("description");
        String image = request.getParameter("imageUrl");

        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO food_items (name, price, description, image_url) VALUES (?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setDouble(2, price);
            pst.setString(3, desc);
            pst.setString(4, image);

            int row = pst.executeUpdate();
            if (row > 0) {
                response.sendRedirect("admin/admin-dashboard.jsp?msg=Food Added Successfully");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/add-food.jsp?error=Database Error");
        }
    }
}