<%@ page import="java.util.List" %>
<%@ page import="com.food.dao.MenuDAO" %>
<%@ page import="com.food.model.Menu" %>
<%@ page import="com.food.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // 1. Get User Session
    User auth = (User) request.getSession().getAttribute("auth");

    // 2. Fetch Food Items
    MenuDAO dao = new MenuDAO();
    List<Menu> products = dao.getAllMenu();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu | Food Ordering System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <%-- Use context path for CSS --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .card-img-top {
            height: 200px;
            object-fit: cover;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="menu.jsp">🍔 FoodOrder</a>
        <div>
            <% if (auth != null) { %>
            <span class="navbar-text text-light me-3">Hi, <%= auth.getUsername() %></span>
            <a class="btn btn-light text-primary fw-bold me-2" href="cart.jsp">
                View Cart 🛒
            </a>
            <%-- Fixed Logout Path --%>
            <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/LogoutServlet">Logout</a>
            <% } else { %>
            <a class="btn btn-outline-light" href="login.jsp">Login</a>
            <% } %>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <h2 class="mb-4 text-center">Our Delicious Menu</h2>

    <% if (request.getParameter("msg") != null) { %>
    <div class="alert alert-success text-center">Item added to cart successfully!</div>
    <% } %>

    <div class="row row-cols-1 row-cols-md-3 g-4">
        <%
            if (products != null && !products.isEmpty()) {
                for (Menu p : products) {
        %>
        <div class="col">
            <div class="card h-100 shadow-sm border-0">
                <%-- Fixed Image Path --%>
                <img src="${pageContext.request.contextPath}/img/<%= p.getImage() %>"
                     class="card-img-top" alt="<%= p.getName() %>">

                <div class="card-body d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h5 class="card-title mb-0"><%= p.getName() %></h5>
                        <span class="badge bg-warning text-dark">Food</span>
                    </div>

                    <p class="card-text text-muted flex-grow-1"><%= p.getDescription() %></p>

                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <h4 class="text-success mb-0">RM <%= String.format("%.2f", p.getPrice()) %></h4>

                        <% if (auth != null) { %>
                        <%-- FIXED: Changed /cart to /CartServlet to match your @WebServlet annotation --%>
                        <a href="${pageContext.request.contextPath}/CartServlet?action=add&id=<%= p.getId() %>"
                           class="btn btn-primary">Add to Cart</a>
                        <% } else { %>
                        <a href="login.jsp" class="btn btn-secondary">Login to Order</a>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
        <%
            }
        } else {
        %>
        <div class="col-12 text-center">
            <p class="alert alert-warning">
                DEBUG: List is empty. Check your database table 'food_items'.
            </p>
        </div>
        <% } %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>