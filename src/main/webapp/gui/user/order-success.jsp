<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Success | FoodOrder</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        .success-card { border: none; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .check-icon { font-size: 5rem; color: #ffbc0d; } /* Yellow Check */
        .btn-mcd-red { background-color: #db0007; color: white; font-weight: bold; border-radius: 12px; padding: 12px 30px; }
        .btn-mcd-red:hover { background-color: #b30006; color: white; transform: scale(1.05); transition: 0.2s; }
    </style>
</head>
<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">
    <div class="col-md-6 text-center">
        <div class="card success-card p-5 bg-white">
            <div class="mb-4">
                <span class="check-icon">✔</span>
            </div>
            <h2 class="fw-bold mb-3" style="color: #27251f;">Order Placed Successfully!</h2>
            <p class="text-muted mb-4 fs-5">
                Thank you for your order. Our kitchen is already preparing your delicious meal.
                It will be delivered to you shortly!
            </p>

            <div class="d-grid gap-2 d-sm-flex justify-content-sm-center">
                <a href="menu.jsp" class="btn btn-mcd-red shadow-sm">Order More Food</a>
            </div>
        </div>

        <p class="mt-4 text-muted small">A receipt has been sent to your registered email.</p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>