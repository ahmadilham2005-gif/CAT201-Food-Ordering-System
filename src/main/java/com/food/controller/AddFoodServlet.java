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

// This @WebServlet line is the "Address" that matches your HTML form
@WebServlet("/AddFoodServlet")
public class AddFoodServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. GET DATA: Grab what the Admin typed in the form
        String name = request.getParameter("foodName");
        String priceStr = request.getParameter("foodPrice");
        String desc = request.getParameter("foodDesc");
        String image = request.getParameter("foodImage");

        // 2. PROCESS: Convert price text to a number
        double price = 0.0;
        try {
            price = Double.parseDouble(priceStr);
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }

        // 3. SAVE: Insert into the Database
        try {
            Connection con = DBConnection.getConnection();

            // This SQL query inserts the data into your 'menu' table
            String sql = "INSERT INTO menu (name, price, description, image_url) VALUES (?, ?, ?, ?)";

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setDouble(2, price);
            pst.setString(3, desc);
            pst.setString(4, image);

            int rowCount = pst.executeUpdate(); // This executes the save

            if (rowCount > 0) {
                System.out.println("✅ SUCCESS: Food added to database.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 4. FINISH: Go back to the dashboard page
        // We use "../" to go back up out of the servlet path
        response.sendRedirect("admin/admin-dashboard.jsp");
    }
}
