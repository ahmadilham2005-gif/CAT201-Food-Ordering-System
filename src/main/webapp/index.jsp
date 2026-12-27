<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %> <%-- FIXED IMPORT --%>
<%@ page import="com.food.dao.MenuDAO" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome to FoodApp</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .food-card { transition: transform 0.2s; }
        .food-card:hover { transform: scale(1.05); }
        .price-tag { font-size: 1.2rem; font-weight: bold; color: #28a745; }
        .card-img-top { height: 200px; object-fit: cover; }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">🍔 FoodApp</a>
        <div class="d-flex">
            <a href="admin/admin-login.jsp" class="btn btn-outline-light btn-sm me-2">Admin Login</a>
            <a href="user/login.jsp" class="btn btn-warning btn-sm">User Login</a>
        </div>
    </div>
</nav>

<div class="bg-primary text-white text-center py-5 mb-5">
    <h1>Delicious Food, Delivered!</h1>
    <p class="lead">Order your favorites now</p>
    <a href="user/menu.jsp" class="btn btn-light btn-lg fw-bold text-primary">View Full Menu</a>
</div>

<div class="container">
    <h2 class="text-center mb-4">Featured Items</h2>

    <div class="row">
        <%
            try {
                // FIXED: Use DBConnection, not MenuDAO
                Connection con = DBConnection.getConnection();

                // Get 3 random items for the homepage
                String sql = "SELECT * FROM food_items LIMIT 3";
                PreparedStatement pst = con.prepareStatement(sql);
                ResultSet rs = pst.executeQuery();

                while(rs.next()) {
        %>

        <div class="col-md-4 mb-4">
            <div class="card h-100 shadow-sm food-card">
                <img src="${pageContext.request.contextPath}/img/<%= rs.getString("image_url") %>" width="50">" class="card-img-top" alt="<%= rs.getString("name") %>">

                <div class="card-body">
                    <h5 class="card-title"><%= rs.getString("name") %></h5>
                    <p class="card-text text-muted"><%= rs.getString("description") %></p>
                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <span class="price-tag">$<%= rs.getDouble("price") %></span>
                        <a href="user/login.jsp" class="btn btn-primary">Order Now</a>
                    </div>
                </div>
            </div>
        </div>

        <%
                }
                con.close();
            } catch (Exception e) {
                // If there is an error, show it on screen so we know
                out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
                e.printStackTrace();
            }
        %>
    </div>
</div>

<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2026 FoodApp Project</p>
</footer>

</body>
</html>