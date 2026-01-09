<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Orders</title>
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
    <h2 class="mb-4">All Orders</h2>

    <table class="table table-hover shadow-sm">
        <thead class="table-light">
        <tr>
            <th>#</th>
            <th>Customer</th>
            <th>Items</th>
            <th>Total</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td>1</td>
            <td>John Doe</td>
            <td>Cheeseburger x2</td>
            <td>$11.98</td>
            <td><span class="badge bg-success">Completed</span></td>
            <td>
                <button class="btn btn-primary btn-sm">View</button>
            </td>
        </tr>
        <tr>
            <td>2</td>
            <td>Jane Smith</td>
            <td>Fries x1</td>
            <td>$2.99</td>
            <td><span class="badge bg-warning text-dark">Pending</span></td>
            <td>
                <button class="btn btn-primary btn-sm">View</button>
            </td>
        </tr>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
