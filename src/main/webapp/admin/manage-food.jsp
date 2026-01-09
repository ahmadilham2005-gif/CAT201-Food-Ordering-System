<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Food</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<nav class="navbar navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand" href="admin-dashboard.jsp">Admin Panel</a>
        <a class="btn btn-outline-light" href="admin-login.jsp">Logout</a>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">Manage Food Items</h2>

    <button class="btn btn-success mb-3">Add New Food</button>

    <table class="table table-hover shadow-sm">
        <thead class="table-light">
        <tr>
            <th>#</th>
            <th>Food Name</th>
            <th>Price</th>
            <th>Category</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td>1</td>
            <td>Cheeseburger</td>
            <td>$5.99</td>
            <td>Burgers</td>
            <td>
                <button class="btn btn-warning btn-sm">Edit</button>
                <button class="btn btn-danger btn-sm">Delete</button>
            </td>
        </tr>
        <tr>
            <td>2</td>
            <td>Fries</td>
            <td>$2.99</td>
            <td>Sides</td>
            <td>
                <button class="btn btn-warning btn-sm">Edit</button>
                <button class="btn btn-danger btn-sm">Delete</button>
            </td>
        </tr>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
