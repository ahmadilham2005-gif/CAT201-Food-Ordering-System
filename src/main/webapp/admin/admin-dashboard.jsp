<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<nav class="navbar navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Admin Panel</a>
        <a class="btn btn-outline-light" href="admin-login.jsp">Logout</a>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">Dashboard</h2>

    <div class="row g-4">
        <div class="col-md-4">
            <div class="card text-white bg-success shadow">
                <div class="card-body">
                    <h5 class="card-title">Total Orders</h5>
                    <p class="card-text fs-3">25</p>
                    <a href="view-orders.jsp" class="btn btn-light btn-sm">View Orders</a>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-white bg-warning shadow">
                <div class="card-body">
                    <h5 class="card-title">Food Items</h5>
                    <p class="card-text fs-3">12</p>
                    <a href="manage-food.jsp" class="btn btn-light btn-sm">Manage Food</a>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-white bg-info shadow">
                <div class="card-body">
                    <h5 class="card-title">Users</h5>
                    <p class="card-text fs-3">50</p>
                </div>
            </div>
        </div>
    </div>

    <div class="row mt-5">
        <div class="col-md-8 mx-auto">
            <div class="card shadow">
                <div class="card-header bg-dark text-white">
                    <h4>Add New Food Item</h4>
                </div>
                <div class="card-body">
                    <form action="/food/AddFoodServlet" method="post">

                        <div class="mb-3">
                            <label class="form-label">Food Name</label>
                            <input type="text" name="foodName" class="form-control" required placeholder="e.g. Cheese Burger">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Price (RM)</label>
                            <input type="number" step="0.01" name="foodPrice" class="form-control" required placeholder="0.00">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="foodDesc" class="form-control" rows="3"></textarea>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Image Filename</label>
                            <input type="text" name="foodImage" class="form-control" placeholder="burger.jpg">
                        </div>

                        <button type="submit" class="btn btn-primary w-100">Add to Menu</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
