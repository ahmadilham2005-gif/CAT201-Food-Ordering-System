<%@ page import="java.util.List" %>
<%@ page import="com.food.dao.CartDAO" %>
<%@ page import="com.food.model.Cart" %>
<%@ page import="com.food.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    CartDAO cartDao = new CartDAO();
    List<Cart> cartList = cartDao.getCartByUser(currentUser.getId());
    double grandTotal = 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Cart | FoodOrder</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        .cart-card { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .navbar { background-color: #27251f !important; } /* McD Dark */
        .btn-mcd-red { background-color: #db0007; color: white; font-weight: bold; border-radius: 10px; }
        .btn-mcd-red:hover { background-color: #b30006; color: white; }
        .btn-mcd-yellow { background-color: #ffbc0d; color: #27251f; font-weight: bold; border-radius: 10px; }
        .btn-mcd-yellow:hover { background-color: #e0a800; }
        .table thead { background-color: #f1f1f1; }
        .food-img-sm { width: 60px; height: 60px; object-fit: contain; border-radius: 10px; background: #f9f9f9; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark shadow sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="menu.jsp">🍔 FoodOrder</a>
        <div class="d-flex">
            <a href="menu.jsp" class="btn btn-outline-light btn-sm me-2">Back to Menu</a>
            <a href="../../logout" class="btn btn-outline-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row">
        <div class="col-lg-8">
            <div class="card cart-card p-4 mb-4">
                <h4 class="fw-bold mb-4">Your Shopping Cart 🛒</h4>

                <% if (cartList.isEmpty()) { %>
                <div class="text-center py-5">
                    <p class="text-muted">Your cart is empty.</p>
                    <a href="menu.jsp" class="btn btn-mcd-yellow">Order Something Now</a>
                </div>
                <% } else { %>
                <table class="table align-middle">
                    <thead>
                    <tr>
                        <th>Item</th>
                        <th>Price</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% for (Cart c : cartList) {
                        grandTotal += (c.getPrice() * c.getQuantity());
                    %>
                    <tr>
                        <td>
                            <div class="d-flex align-items-center">
                                <img src="../../img/<%= c.getFoodImage() %>" class="food-img-sm me-3" alt="food">
                                <div>
                                    <div class="fw-bold"><%= c.getFoodName() %></div>
                                    <small class="text-muted">Qty: <%= c.getQuantity() %></small>
                                </div>
                            </div>
                        </td>
                        <td class="fw-bold text-danger">RM <%= String.format("%.2f", c.getPrice()) %></td>
                        <td>
                            <form action="../../cart" method="post" style="margin:0;">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="cartId" value="<%= c.getId() %>">
                                <button type="submit" class="btn btn-link text-muted p-0">Remove</button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } %>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card cart-card p-4">
                <h5 class="fw-bold mb-3">Order Summary</h5>
                <div class="d-flex justify-content-between mb-2">
                    <span>Subtotal</span>
                    <span>RM <%= String.format("%.2f", grandTotal) %></span>
                </div>
                <div class="d-flex justify-content-between mb-2">
                    <span>Delivery</span>
                    <span class="text-success">FREE</span>
                </div>
                <hr>
                <div class="d-flex justify-content-between mb-4">
                    <span class="fw-bold fs-5">Total</span>
                    <span class="fw-bold fs-5 text-danger">RM <%= String.format("%.2f", grandTotal) %></span>
                </div>

                <form action="order-success.jsp" method="post">
                    <button type="submit" class="btn btn-mcd-red w-100 py-3 fs-5 shadow-sm"
                            <%= (cartList.isEmpty() ? "disabled" : "") %>>
                        Proceed to Checkout
                    </button>
                </form>

                <p class="text-center mt-3 small text-muted">Secure Payment Powered by FoodOrder</p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>