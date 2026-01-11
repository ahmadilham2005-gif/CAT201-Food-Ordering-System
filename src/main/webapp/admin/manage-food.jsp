<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<!DOCTYPE html>
<html>
<div class="container mt-3">
    <a href="admin-dashboard.jsp" class="btn btn-outline-secondary btn-sm">
        <i class="bi bi-arrow-left"></i> Back to Dashboard
    </a>
</div>
<head>
    <title>Manage Food</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-primary mb-4">
    <div class="container-fluid"><a class="navbar-brand" href="admin-dashboard.jsp">Admin Panel</a></div>
</nav>
<div class="container">
    <div class="card shadow">
        <div class="card-body">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-dark">
                <tr><th>ID</th><th>Image</th><th>Name</th><th>Price</th><th>Action</th></tr>
                </thead>
                <tbody>
                <%
                    try (Connection con = DBConnection.getConnection();
                         PreparedStatement pst = con.prepareStatement("SELECT * FROM food_items");
                         ResultSet rs = pst.executeQuery()) {
                        while(rs.next()) {
                            int currentId = rs.getInt("id");
                %>
                <tr>
                    <td><%= currentId %></td>
                    <td><img src="${pageContext.request.contextPath}/img/<%= rs.getString("image_url") %>" width="50" class="rounded shadow-sm"></td>
                    <td><%= rs.getString("name") %></td>
                    <td>RM <%= String.format("%.2f", rs.getDouble("price")) %></td>
                    <td>
                        <a href="edit-food.jsp?id=<%= currentId %>" class="btn btn-warning btn-sm">Edit</a>
                        <a href="${pageContext.request.contextPath}/DeleteFoodServlet?id=<%= currentId %>"
                           onclick="return confirm('Delete item <%= currentId %>?')" class="btn btn-danger btn-sm">Delete</a>
                    </td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='5' class='alert alert-danger'>Error: " + e.getMessage() + "</td></tr>");
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>