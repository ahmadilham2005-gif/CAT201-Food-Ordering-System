<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu | Food Ordering System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="#">FoodOrder</a>
        <div>
            <a class="btn btn-outline-light me-2" href="cart.jsp">Cart <span class="badge bg-light text-dark">3</span></a>
            <a class="btn btn-outline-light" href="login.jsp">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">Food Menu</h2>
    <div class="row row-cols-1 row-cols-md-3 g-4">

        <!-- Example food card -->
        <div class="col">
            <div class="card h-100 shadow-sm">
                <img src="../img/burger.jpg" class="card-img-top" alt="Burger">
                <div class="card-body">
                    <h5 class="card-title">Cheeseburger</h5>
                    <p class="card-text">$5.99</p>
                    <button class="btn btn-primary w-100">Add to Cart</button>
                </div>
            </div>
        </div>

        <!-- Add more cards here -->
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
