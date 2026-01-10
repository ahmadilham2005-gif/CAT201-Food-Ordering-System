<%@ page import="java.util.List" %>
<%@ page import="com.food.dao.MenuDAO" %>
<%@ page import="com.food.model.Menu" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // 1. Fetch data using your existing DAO and Model logic
    MenuDAO menuDao = new MenuDAO();
    List<Menu> allFood = menuDao.getAllMenu();

    // Check login status (Optional but recommended)
    com.food.model.User currentUser = (com.food.model.User) session.getAttribute("currentUser");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Menu | FoodOrder</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />

    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

        /* Category Header Style */
        .category-header {
            background-color: #ffbc0d; /* McD Yellow */
            color: #27251f;
            display: inline-block;
            padding: 10px 30px;
            border-radius: 0 20px 20px 0;
            font-weight: 900;
            font-size: 1.5rem;
            margin-top: 40px;
            margin-bottom: 10px;
            border-left: 10px solid #db0007; /* McD Red */
            box-shadow: 2px 2px 5px rgba(0,0,0,0.1);
        }

        .swiper { width: 100%; padding: 20px 0 50px 0; }
        .swiper-slide { width: 280px; } /* Fixed width for sliding cards */

        .food-card {
            border: none;
            border-radius: 15px;
            transition: transform 0.2s;
            background: white;
        }
        .food-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }

        .price-tag { color: #db0007; font-weight: bold; font-size: 1.2rem; }
        .btn-add { background-color: #ffbc0d; border: none; color: black; font-weight: bold; transition: 0.2s; }
        .btn-add:hover { background-color: #e0a800; transform: scale(1.05); }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">🍔 FoodOrder</a>
        <div class="d-flex align-items-center">
            <% if (currentUser != null) { %>
            <span class="text-white me-3">Hi, <%= currentUser.getUsername() %></span>
            <% } %>
            <a href="cart.jsp" class="btn btn-warning btn-sm fw-bold me-2">🛒 My Cart</a>
            <a href="../../logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="text-white text-center py-5" style="background: linear-gradient(45deg, #db0007, #ff787d);">
    <h1 class="display-4 fw-bold">Deliciousness Delivered</h1>
    <p class="lead">Select your favorites from our premium menu.</p>
</div>

<div class="container pb-5">

    <%-- Status Message for Adding to Cart --%>
    <% if ("added".equals(request.getParameter("status"))) { %>
    <div class="alert alert-success mt-3 alert-dismissible fade show" role="alert">
        Item successfully added to cart! 🛒
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
    <% } %>

    <%!
        // Helper function to generate Card HTML using the Menu Model
        String getCardHtml(com.food.model.Menu f) {
            return "<div class='swiper-slide'>" +
                    "  <div class='card shadow-sm food-card h-100'>" +
                    "    <div class='bg-light text-center py-4' style='border-radius: 15px 15px 0 0;'>" +
                    "        <img src='../../img/" + f.getImage() + "' alt='img' style='height:130px; max-width:100%; object-fit: contain;'>" +
                    "    </div>" +
                    "    <div class='card-body text-center'>" +
                    "      <h5 class='card-title fw-bold'>" + f.getName() + "</h5>" +
                    "      <p class='text-muted small' style='height: 40px; overflow: hidden;'>" + f.getDescription() + "</p>" +
                    "      <div class='d-flex justify-content-between align-items-center mt-3'>" +
                    "        <span class='price-tag'>RM " + f.getPrice() + "</span>" +
                    "        <form action='../../cart' method='post' style='margin:0;'>" +
                    "            <input type='hidden' name='action' value='add'>" +
                    "            <input type='hidden' name='foodId' value='" + f.getId() + "'>" +
                    "            <button type='submit' class='btn btn-add btn-sm rounded-pill px-3 shadow-sm'>Add</button>" +
                    "        </form>" +
                    "      </div>" +
                    "    </div>" +
                    "  </div>" +
                    "</div>";
        }
    %>

    <%-- Category: Burgers --%>
    <div class="category-header">🍔 Burgers & Mains</div>
    <div class="swiper mySwiper">
        <div class="swiper-wrapper">
            <%
                for(Menu f : allFood) {
                    if(f.getCategory() != null && f.getCategory().equalsIgnoreCase("Burgers")) {
                        out.print(getCardHtml(f));
                    }
                }
            %>
        </div>
        <div class="swiper-button-next"></div>
        <div class="swiper-button-prev"></div>
    </div>

    <%-- Category: Breakfast --%>
    <div class="category-header">☀️ Morning Breakfast</div>
    <div class="swiper mySwiper">
        <div class="swiper-wrapper">
            <%
                for(Menu f : allFood) {
                    if(f.getCategory() != null && f.getCategory().equalsIgnoreCase("Breakfast")) {
                        out.print(getCardHtml(f));
                    }
                }
            %>
        </div>
        <div class="swiper-button-next"></div>
        <div class="swiper-button-prev"></div>
    </div>

    <%-- Category: Drinks --%>
    <div class="category-header">🥤 Refreshments</div>
    <div class="swiper mySwiper">
        <div class="swiper-wrapper">
            <%
                for(Menu f : allFood) {
                    if(f.getCategory() != null && f.getCategory().equalsIgnoreCase("Drinks")) {
                        out.print(getCardHtml(f));
                    }
                }
            %>
        </div>
        <div class="swiper-button-next"></div>
        <div class="swiper-button-prev"></div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<script>
    // Initialize Swiper for all sliders
    var swiper = new Swiper(".mySwiper", {
        slidesPerView: "auto",
        spaceBetween: 25,
        grabCursor: true,
        navigation: {
            nextEl: ".swiper-button-next",
            prevEl: ".swiper-button-prev",
        },
    });
</script>

</body>
</html>