<%@ page import="com.food.dao.CartDAO" %>
<%@ page import="com.food.model.Cart" %>
<%@ page import="java.util.List" %>
<%@ page import="com.food.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // 1. Security Check: User must be logged in
    User auth = (User) request.getSession().getAttribute("auth");
    if (auth == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 2. Fetch Cart Items for this user using the DAO
    CartDAO cartDao = new CartDAO();
    List<Cart> cartItems = cartDao.getCartByUser(auth.getId());

    // 3. Calculate Grand Total
    double grandTotal = 0;
    if (cartItems != null) {
        for (Cart c : cartItems) {
            grandTotal += (c.getPrice() * c.getQuantity());
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart | Food Ordering System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="menu.jsp">Back to Menu</a>
        <span class="navbar-text text-white">Total: RM <%= String.format("%.2f", grandTotal) %></span>
    </div>
</nav>

<div class="container">
    <h2 class="mb-4">Shopping Cart</h2>

    <% if (cartItems == null || cartItems.isEmpty()) { %>
    <div class="alert alert-info text-center">
        Your cart is empty. <a href="menu.jsp">Go order some food!</a>
    </div>
    <% } else { %>

    <div class="card shadow">
        <div class="card-body">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                <tr>
                    <th>Item</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Total</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>

                <% for (Cart c : cartItems) { %>
                <tr>
                    <td>
                        <div class="d-flex align-items-center">
                            <%-- Fixed: Using getImage() to match your Cart model --%>
                            <img src="../img/<%= c.getImage() %>" alt="img" style="width: 50px; height: 50px; object-fit: cover; margin-right: 10px; border-radius: 5px;">
                            <%-- Fixed: Using getName() to match your Cart model --%>
                            <span class="fw-bold text-capitalize"><%= c.getName() %></span>
                        </div>
                    </td>
                    <td>RM <%= String.format("%.2f", c.getPrice()) %></td>
                    <td>
                        <div class="btn-group btn-group-sm">
                            <%-- Fixed: Using getCartId() for cart management actions --%>
                            <a href="${pageContext.request.contextPath}/CartServlet?action=dec&id=<%= c.getCartId() %>" class="btn btn-outline-secondary">-</a>
                            <button class="btn btn-outline-secondary" disabled><%= c.getQuantity() %></button>
                            <a href="${pageContext.request.contextPath}/CartServlet?action=inc&id=<%= c.getCartId() %>" class="btn btn-outline-secondary">+</a>
                        </div>
                    </td>
                    <td>RM <%= String.format("%.2f", (c.getPrice() * c.getQuantity())) %></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/CartServlet?action=remove&id=<%= c.getCartId() %>" class="btn btn-danger btn-sm">Remove</a>
                    </td>
                </tr>
                <% } %>

                </tbody>
            </table>
        </div>
        <div class="card-footer bg-white d-flex justify-content-between align-items-center py-3">
            <h4 class="mb-0">Grand Total: <span class="text-success">RM <%= String.format("%.2f", grandTotal) %></span></h4>
            <%-- Directing to the CheckoutServlet to finalize the order --%>
            <a href="${pageContext.request.contextPath}/CheckoutServlet" class="btn btn-success btn-lg">Place Order</a>
        </div>
    </div>

    <% } %>
</div>

<%-- ... existing imports and total calculation logic remains the same ... --%>

<div class="card-footer bg-white d-flex justify-content-between align-items-center py-3">
    <h4 class="mb-0">Grand Total: <span class="text-success">RM <%= String.format("%.2f", grandTotal) %></span></h4>

    <%-- Improved: Using a Form with POST for security --%>
    <form action="${pageContext.request.contextPath}/CheckoutServlet" method="post" onsubmit="return confirm('Are you sure you want to place this order?');">
        <button type="submit" class="btn btn-success btn-lg px-5 shadow-sm">
            Place Order Now
        </button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>