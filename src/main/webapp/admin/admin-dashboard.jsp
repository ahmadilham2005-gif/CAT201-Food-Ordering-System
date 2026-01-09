<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // --- JAVA CODE TO COUNT DATA ---
    int totalOrders = 0;
    int totalFood = 0;
    int totalCustomers = 0; // Changed from Admins to Customers

    try {
        Connection con = DBConnection.getConnection();

        // 1. Count Total Orders
        String sql1 = "SELECT COUNT(*) FROM orders";
        PreparedStatement pst1 = con.prepareStatement(sql1);
        ResultSet rs1 = pst1.executeQuery();
        if (rs1.next()) {
            totalOrders = rs1.getInt(1);
        }

        // 2. Count Food Items
        String sql2 = "SELECT COUNT(*) FROM menu";
        PreparedStatement pst2 = con.prepareStatement(sql2);
        ResultSet rs2 = pst2.executeQuery();
        if (rs2.next()) {
            totalFood = rs2.getInt(1);
        }

        // 3. Count Unique Customers (People who ordered)
        // DISTINCT means: if "Ali" orders 5 times, he is counted as 1 customer.
        String sql3 = "SELECT COUNT(DISTINCT customer_name) FROM orders";
        PreparedStatement pst3 = con.prepareStatement(sql3);
        ResultSet rs3 = pst3.executeQuery();
        if (rs3.next()) {
            totalCustomers = rs3.getInt(1);
        }

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

    <style>
        .card-counter {
            box-shadow: 2px 2px 10px #DADADA;
            margin: 5px;
            padding: 20px 10px;
            background-color: #fff;
            height: 100px;
            border-radius: 5px;
            transition: .3s linear all;
            position: relative; /* Fix for absolute positioning */
        }
        .card-counter:hover {
            box-shadow: 4px 4px 20px #DADADA;
            transform: scale(1.02);
        }
        .card-counter.primary {
            background-color: #007bff;
            color: #FFF;
        }
        .card-counter.success {
            background-color: #198754;
            color: #FFF;
        }
        .card-counter.warning {
            background-color: #ffc107;
            color: #FFF;
        }

        /* Icon Style */
        .card-counter i {
            font-size: 5em;
            opacity: 0.2;
            position: absolute;
            left: 15px;
            top: 15px;
        }

        /* Number Style */
        .card-counter .count-numbers {
            position: absolute;
            right: 35px;
            top: 15px;
            font-size: 32px;
            display: block;
            font-weight: bold;
            color: white !important; /* Force White Color */
            text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
        }

        /* Label Style */
        .card-counter .count-name {
            position: absolute;
            right: 35px;
            top: 60px;
            font-style: italic;
            text-transform: capitalize;
            opacity: 0.9;
            display: block;
            font-size: 18px;
            color: white !important; /* Force White Color */
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark shadow mb-4">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Admin Dashboard</a>
        <div class="d-flex">
            <span class="navbar-text text-white me-3">Welcome, Admin</span>
            <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-outline-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container">
    <h3 class="mb-4">Dashboard Overview</h3>

    <div class="row">
        <div class="col-md-4">
            <div class="card-counter success">
                <i class="fa fa-shopping-cart"></i>
                <span class="count-numbers"><%= totalOrders %></span>
                <span class="count-name">Total Orders</span>
                <a href="view-orders.jsp" class="stretched-link"></a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-counter warning">
                <i class="fa fa-utensils"></i>
                <span class="count-numbers"><%= totalFood %></span>
                <span class="count-name">Food Items</span>
                <a href="manage-food.jsp" class="stretched-link"></a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-counter primary">
                <i class="fa fa-users"></i>
                <span class="count-numbers"><%= totalCustomers %></span>
                <span class="count-name">Customers</span>
            </div>
        </div>
    </div>

    <div class="row mt-5">
        <div class="col-md-6">
            <div class="card shadow">
                <div class="card-header bg-white fw-bold">Quick Actions</div>
                <div class="card-body">
                    <a href="manage-food.jsp" class="btn btn-warning w-100 mb-2">Add / Edit Food</a>
                    <a href="view-orders.jsp" class="btn btn-success w-100">View Incoming Orders</a>
                </div>
            </div>
        </div>
        <div class="col-md-6">
             <div class="alert alert-info">
                 <strong>System Status:</strong> <br>
                 Server is running smoothly. <br>
                 Database Connected.
             </div>
        </div>
    </div>
</div>

</body>
</html>