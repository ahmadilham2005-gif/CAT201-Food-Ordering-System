<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Orders</title>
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
                    try {
                        Connection con = DBConnection.getConnection();
                        // Get latest orders first (DESC)
                        String sql = "SELECT * FROM orders ORDER BY id DESC";
                        PreparedStatement pst = con.prepareStatement(sql);
                        ResultSet rs = pst.executeQuery();

                        while(rs.next()) {
                            String status = rs.getString("status");
                            String badgeColor = "bg-warning"; // Default yellow for Pending

                            if(status.equals("Completed")) {
                                badgeColor = "bg-success"; // Green for Completed
                            } else if (status.equals("Cancelled")) {
                                badgeColor = "bg-danger"; // Red for Cancelled
                            }
                %>

                <tr>
                    <td>#<%= rs.getInt("id") %></td>
                    <td class="fw-bold"><%= rs.getString("customer_name") %></td>
                    <td><%= rs.getString("food_name") %></td>
                    <td><%= rs.getInt("quantity") %></td>
                    <td>RM <%= rs.getDouble("total_price") %></td>
                    <td><%= rs.getString("order_date") %></td>

                    <td>
                        <span class="badge <%= badgeColor %>"><%= status %></span>
                    </td>

                    <td>
                        <% if(!status.equals("Completed")) { %>
                            <a href="${pageContext.request.contextPath}/UpdateOrderServlet?id=<%= rs.getInt("id") %>&status=Completed"
                               class="btn btn-success btn-sm">Mark Complete</a>
                        <% } else { %>
                            <span class="text-muted"><small>No Action</small></span>
                        <% } %>
                    </td>
                </tr>

                <%
                        }
                        con.close();
                    } catch (Exception e) {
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