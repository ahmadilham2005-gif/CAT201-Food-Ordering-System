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

@WebServlet("/UpdateOrderServlet")
public class UpdateOrderServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String status = request.getParameter("status");

        try {
            int id = Integer.parseInt(idStr);

            Connection con = DBConnection.getConnection();
            String sql = "UPDATE orders SET status = ? WHERE id = ?";
            PreparedStatement pst = con.prepareStatement(sql);

            pst.setString(1, status);
            pst.setInt(2, id);

            pst.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Refresh the page
        response.sendRedirect("admin/view-orders.jsp");
    }
}
