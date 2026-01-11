<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<div class="container mt-3">
    <a href="admin-dashboard.jsp" class="btn btn-outline-secondary btn-sm">
        <i class="bi bi-arrow-left"></i> Back to Dashboard
    </a>
</div>
<head>
    <title>Add Food Item</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">
<div class="container" style="max-width: 600px;">
    <div class="card shadow">
        <div class="card-header bg-success text-white"><h3>Add New Food Item</h3></div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/AddFoodServlet" method="post">
                <div class="mb-3">
                    <label>Food Name</label>
                    <input type="text" name="foodName" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label>Price ($)</label>
                    <input type="number" step="0.01" name="price" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label>Description</label>
                    <textarea name="description" class="form-control"></textarea>
                </div>
                <div class="mb-3">
                    <label>Image URL (e.g., burger.jpg)</label>
                    <input type="text" name="imageUrl" class="form-control">
                </div>
                <button type="submit" class="btn btn-success w-100">Save Food Item</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>