package com.food.controller.admin;

import com.food.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/EditFoodServlet")
public class EditFoodServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve updated data from the form
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        String desc = request.getParameter("desc");
        String image = request.getParameter("image");

        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE food_items SET name=?, price=?, description=?, image_url=? WHERE id=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setDouble(2, price);
            pst.setString(3, desc);
            pst.setString(4, image);
            pst.setInt(5, id);

            int row = pst.executeUpdate();
            if (row > 0) {
                response.sendRedirect("admin/manage-food.jsp?msg=Food Updated Successfully");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/manage-food.jsp?error=Update Failed");
        }
    }
}