package com.food.controller.admin;

import com.food.dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateOrderServlet")
public class UpdateOrderServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParam = request.getParameter("id");
        String status = request.getParameter("status");

        if (idParam == null || status == null) {
            response.sendRedirect(request.getContextPath() + "/admin/view-orders.jsp?error=Missing Information");
            return;
        }

        OrderDAO orderDao = new OrderDAO();
        boolean success = orderDao.updateOrderStatus(Integer.parseInt(idParam), status);

        if (success) {
            response.sendRedirect(request.getContextPath() + "/admin/view-orders.jsp?msg=Order Status Updated");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/view-orders.jsp?error=Update Failed");
        }
    }
}