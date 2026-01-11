package com.food.controller;

import com.food.dao.DBConnection; // Ensure this matches your final filename
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
// Jakarta imports for Tomcat 10.1 compatibility
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteFoodServlet")
public class DeleteFoodServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // 1. Get the ID from the URL link in manage-food.jsp
        String idStr = request.getParameter("id");

        if (idStr != null) {
            try {
                Connection con = DBConnection.getConnection();
                // SQL to remove the item from the menu table
                String sql = "DELETE FROM menu WHERE id = ?";
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setInt(1, Integer.parseInt(idStr));

                int rowCount = pst.executeUpdate();

                if (rowCount > 0) {
                    // Redirect back with success status
                    response.sendRedirect("gui/admin/manage-food.jsp?delete=success");
                } else {
                    response.sendRedirect("gui/admin/manage-food.jsp?delete=failed");
                }
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("gui/admin/manage-food.jsp?delete=error");
            }
        }
    }
}