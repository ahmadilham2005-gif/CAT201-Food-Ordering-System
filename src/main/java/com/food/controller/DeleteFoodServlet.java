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

@WebServlet("/DeleteFoodServlet")
public class DeleteFoodServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. GET THE ID: Which food item to delete?
        String idStr = request.getParameter("id");

        try {
            int id = Integer.parseInt(idStr);

            // 2. DELETE IT from Database
            Connection con = DBConnection.getConnection();
            String sql = "DELETE FROM menu WHERE id = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setInt(1, id);

            pst.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 3. REFRESH: Go back to the list page
        response.sendRedirect("admin/manage-food.jsp");
    }
}
