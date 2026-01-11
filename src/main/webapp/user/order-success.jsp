<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Success | Food Ordering System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .success-icon {
            font-size: 5rem;
            color: #198754;
            animation: scaleUp 0.5s ease-out;
        }
        @keyframes scaleUp {
            0% { transform: scale(0); }
            100% { transform: scale(1); }
        }
        @media print {
            .no-print { display: none; }
            .card { border: none !important; shadow: none !important; }
        }
    </style>
</head>
<body class="bg-light">

<div class="container d-flex align-items-center justify-content-center vh-100">
    <div class="card p-5 shadow-lg text-center border-0" style="max-width: 500px; border-radius: 20px;">

        <div class="success-icon mb-3">
            <i class="bi bi-check2-circle"></i>
        </div>

        <h1 class="fw-bold mb-2">Order Confirmed!</h1>
        <p class="text-muted">Thank you for your purchase. Your delicious food is being prepared and will be ready shortly.</p>

        <div class="bg-white border rounded p-3 my-4 text-start">
            <h6 class="text-uppercase text-muted small fw-bold">Order Details</h6>
            <div class="d-flex justify-content-between">
                <span>Status:</span>
                <span class="badge bg-warning text-dark">Pending</span>
            </div>
            <div class="d-flex justify-content-between mt-2">
                <span>Estimated Time:</span>
                <span class="fw-bold">20 - 30 mins</span>
            </div>
        </div>

        <div class="d-grid gap-2 no-print">
            <a href="menu.jsp" class="btn btn-primary btn-lg rounded-pill">
                <i class="bi bi-house-door me-2"></i>Back to Menu
            </a>
            <button onclick="window.print()" class="btn btn-outline-secondary rounded-pill">
                <i class="bi bi-printer me-2"></i>Print Receipt
            </button>
        </div>

        <p class="mt-4 small text-muted no-print">
            Need help? <a href="#" class="text-decoration-none">Contact Support</a>
        </p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>