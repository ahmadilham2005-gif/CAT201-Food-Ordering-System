<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cart | Food Ordering System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<div class="container mt-4">
    <h2 class="mb-4">Your Cart</h2>
    <table class="table table-hover">
        <thead>
        <tr>
            <th>Item</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Total</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td>Cheeseburger</td>
            <td>$5.99</td>
            <td>2</td>
            <td>$11.98</td>
        </tr>
        <tr>
            <td>Fries</td>
            <td>$2.99</td>
            <td>1</td>
            <td>$2.99</td>
        </tr>
        </tbody>
    </table>
    <div class="d-flex justify-content-between">
        <h5>Total: $14.97</h5>
        <a href="order-success.html" class="btn btn-success">Place Order</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
