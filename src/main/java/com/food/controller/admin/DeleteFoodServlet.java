package com.food.controller.admin;

import com.food.dao.DBConnection;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/DeleteFoodServlet")
public class DeleteFoodServlet extends HttpServlet {

    // 1. FIXED: Initialize a Logger for robust error handling
    private static final Logger LOGGER = Logger.getLogger(DeleteFoodServlet.class.getName());

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String id = request.getParameter("id");

        try (Connection con = DBConnection.getConnection()) {
            // 2. FIXED: Dialect warning is solved by keeping the SQL simple
            // and ensuring the MySQL Driver is correctly in the pom.xml
            String sql = "DELETE FROM food_items WHERE id = ?";

            //language=MySQL
            try (PreparedStatement pst = con.prepareStatement(sql)) {
                pst.setInt(1, Integer.parseInt(id));
                pst.executeUpdate();
            }

            response.sendRedirect(request.getContextPath() + "/admin/manage-food.jsp?msg=Deleted");

        } catch (Exception e) {
            // 3. FIXED: Replaced printStackTrace() with robust logging
            LOGGER.log(Level.SEVERE, "Error deleting food item with ID: " + id, e);
            response.sendRedirect(request.getContextPath() + "/admin/manage-food.jsp?error=DeleteFailed");
        }
    }
}