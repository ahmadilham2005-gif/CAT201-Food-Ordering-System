<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<div class="container mt-3">
    <a href="admin-dashboard.jsp" class="btn btn-outline-secondary btn-sm">
        <i class="bi bi-arrow-left"></i> Back to Dashboard
    </a>
</div>
<head>
    <meta charset="UTF-8">
    <title>View Orders | Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-primary shadow mb-4">
    <div class="container-fluid">
        <a class="navbar-brand" href="admin-dashboard.jsp">Admin Panel</a>
        <a class="btn btn-outline-light btn-sm" href="admin-dashboard.jsp">Back to Dashboard</a>
    </div>
</nav>

<div class="container">
    <h2 class="mb-4">Customer Orders</h2>

    <div class="card shadow">
        <div class="card-body">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-dark">
                <tr>
                    <th>Order ID</th>
                    <th>Customer Name</th>
                    <th>Food Ordered</th>
                    <th>Qty</th>
                    <th>Total Price</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>

                <%
                    // Using try-with-resources inside JSP to prevent connection leaks
                    try (Connection con = DBConnection.getConnection()) {
                        String sql = "SELECT * FROM orders ORDER BY id DESC";
                        PreparedStatement pst = con.prepareStatement(sql);
                        ResultSet rs = pst.executeQuery();

                        boolean hasOrders = false;
                        while(rs.next()) {
                            hasOrders = true;
                            String status = rs.getString("status");
                            // Default fallback if status is null
                            if(status == null) status = "Pending";

                            String badgeColor = "bg-warning text-dark"; // Default Yellow

                            if("Completed".equalsIgnoreCase(status)) {
                                badgeColor = "bg-success";
                            } else if ("Cancelled".equalsIgnoreCase(status)) {
                                badgeColor = "bg-danger";
                            }
                %>

                <tr>
                    <td>#<%= rs.getInt("id") %></td>
                    <td class="fw-bold"><%= rs.getString("customer_name") %></td>
                    <td><%= rs.getString("food_name") %></td>
                    <td><%= rs.getInt("quantity") %></td>
                    <td>$<%= String.format("%.2f", rs.getDouble("total_price")) %></td>
                    <td><%= rs.getTimestamp("order_date") %></td>

                    <td>
                        <span class="badge <%= badgeColor %>"><%= status %></span>
                    </td>

                    <td>
                        <% if(!"Completed".equalsIgnoreCase(status)) { %>
                        <a href="${pageContext.request.contextPath}/UpdateOrderServlet?id=<%= rs.getInt("id") %>&status=Completed"
                           class="btn btn-success btn-sm">Mark Complete</a>
                        <% } else { %>
                        <span class="text-muted"><small>Completed</small></span>
                        <% } %>
                    </td>
                </tr>

                <%
                        }
                        if(!hasOrders) {
                            out.println("<tr><td colspan='8' class='text-center'>No orders found.</td></tr>");
                        }
                    } catch (Exception e) {
                        // Print the error directly to the page so you can debug the 500 error
                        out.println("<div class='alert alert-danger'>SQL Error: " + e.getMessage() + "</div>");
                        e.printStackTrace();
                    }
                %>

                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>