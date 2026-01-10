<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
        .login-card {
            width: 100%;
            max-width: 400px;
            padding: 2rem;
            border-radius: 10px;
        }
    </style>
</head>
<body>

<div class="card login-card shadow">
    <div class="text-center mb-4">
        <h3>Admin Login</h3>
        <p class="text-muted">Please sign in to continue</p>
    </div>

    <form action="${pageContext.request.contextPath}/AdminLoginServlet" method="post">

        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger">Invalid Username or Password</div>
        <% } %>

        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="username" class="form-control" required placeholder="Enter username">
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" required placeholder="Enter password">
        </div>

        <button type="submit" class="btn btn-primary w-100">Sign In</button>

        <div class="text-center mt-3">
            <a href="../index.jsp" class="text-decoration-none">Back to Website</a>
        </div>
    </form>
</div>

</body>
</html>