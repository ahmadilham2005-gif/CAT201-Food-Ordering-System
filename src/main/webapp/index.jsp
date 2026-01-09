<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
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
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">🍔 FoodApp</a>
        <div class="d-flex">
            <a href="admin/admin-login.jsp" class="btn btn-outline-light btn-sm">Admin Login</a>
        </div>
    </div>
</nav>

<div class="bg-primary text-white text-center py-5 mb-5">
    <h1>Delicious Food, Delivered!</h1>
    <p class="lead">Order your favorites now</p>
</div>

<div class="container">
    <h2 class="text-center mb-4">Our Menu</h2>

    <div class="row">
        <%
            try {
                Connection con = DBConnection.getConnection();
                // Get all food items
                String sql = "SELECT * FROM menu";
                PreparedStatement pst = con.prepareStatement(sql);
                ResultSet rs = pst.executeQuery();

                while(rs.next()) {
        %>

        <div class="col-md-4 mb-4">
            <div class="card h-100 shadow-sm food-card">
                <div class="card-header bg-secondary text-white text-center">
                   Example Image: <%= rs.getString("image_url") %>
                </div>

                <div class="card-body">
                    <h5 class="card-title"><%= rs.getString("name") %></h5>
                    <p class="card-text text-muted"><%= rs.getString("description") %></p>
                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <span class="price-tag">RM <%= rs.getDouble("price") %></span>
                        <button class="btn btn-primary">Add to Cart</button>
                    </div>
                </div>
            </div>
        </div>

        <%
                }
                con.close();
            } catch (Exception e) {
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