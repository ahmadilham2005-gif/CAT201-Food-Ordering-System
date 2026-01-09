<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Food</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-dark bg-primary mb-4">
    <div class="container-fluid">
        <a class="navbar-brand" href="admin-dashboard.jsp">Admin Panel</a>
        <a class="btn btn-outline-light" href="admin-dashboard.jsp">Back to Dashboard</a>
    </div>
</nav>

<div class="container">
    <h2 class="mb-4">Food Menu List</h2>

    <div class="card shadow">
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Price (RM)</th>
                    <th>Description</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>

                <%
                    // 1. CONNECT TO DATABASE
                    try {
                        Connection con = DBConnection.getConnection();
                        String sql = "SELECT * FROM menu";
                        PreparedStatement pst = con.prepareStatement(sql);
                        ResultSet rs = pst.executeQuery();

                        // 2. LOOP THROUGH EVERY FOOD ITEM
                        while(rs.next()) {
                %>

                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td>
                        <span class="badge bg-secondary"><%= rs.getString("image_url") %></span>
                    </td>
                    <td class="fw-bold"><%= rs.getString("name") %></td>
                    <td>RM <%= rs.getDouble("price") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td>
                        <a href="edit-food.jsp?id=<%= rs.getInt("id") %>" class="btn btn-warning btn-sm">Edit</a>

                        <a href="${pageContext.request.contextPath}/DeleteFoodServlet?id=<%= rs.getInt("id") %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Are you sure you want to delete this food?');">
                            Delete
                        </a>
                    </td>
                </tr>

                <%
                        } // End of While Loop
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