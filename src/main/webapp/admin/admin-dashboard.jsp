<%@ page import="com.food.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // SECURITY CHECK: Ensure user is logged in as admin
    if (session.getAttribute("adminObj") == null) {
        // Redirect back to the ADMIN login, not the user login
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - FoodApp</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">🍔 Admin Panel</a>
        <div class="d-flex">
            <span class="navbar-text me-3">Welcome, <%= session.getAttribute("adminObj") %></span>
            <a href="../index.jsp" class="btn btn-outline-info btn-sm me-2">View Site</a>
            <a href="logout.jsp" class="btn btn-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <% String msg = request.getParameter("msg");
        if(msg != null) { %>
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <strong>Success!</strong> <%= msg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% } %>

    <div class="row text-center">
        <h2 class="mb-4">Management Console</h2>

        <div class="col-md-4 mb-4">
            <div class="card shadow border-0 h-100">
                <div class="card-body">
                    <i class="bi bi-plus-circle-fill text-success" style="font-size: 3rem;"></i>
                    <h5 class="card-title mt-3">Add Food</h5>
                    <p class="card-text text-muted">Add new items to the menu.</p>
                    <a href="add-food.jsp" class="btn btn-success w-100">Go to Add Food</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card shadow border-0 h-100">
                <div class="card-body">
                    <i class="bi bi-list-stars text-primary" style="font-size: 3rem;"></i>
                    <h5 class="card-title mt-3">Manage Menu</h5>
                    <p class="card-text text-muted">Edit or Delete existing food items.</p>
                    <a href="manage-food.jsp" class="btn btn-primary w-100">View Menu</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card shadow border-0 h-100">
                <div class="card-body">
                    <i class="bi bi-cart-check-fill text-warning" style="font-size: 3rem;"></i>
                    <h5 class="card-title mt-3">View Orders</h5>
                    <p class="card-text text-muted">Check customer orders and status.</p>
                    <a href="view-orders.jsp" class="btn btn-warning w-100">See Orders</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>