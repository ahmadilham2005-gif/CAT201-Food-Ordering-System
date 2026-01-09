<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login & Register | FoodOrder</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        .auth-card { border: none; border-radius: 20px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .nav-tabs { border: none; background: #eee; border-radius: 10px; padding: 5px; }
        .nav-link { border: none !important; border-radius: 8px !important; color: #555; font-weight: 600; }
        .nav-link.active { background-color: #ffbc0d !important; color: #27251f !important; }
        .btn-mcd { background-color: #db0007; color: white; font-weight: bold; border-radius: 10px; transition: 0.3s; }
        .btn-mcd:hover { background-color: #b30006; transform: scale(1.02); }
        .mcd-logo { font-size: 3rem; margin-bottom: 10px; }
    </style>
</head>
<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">
    <div class="col-md-5">
        <div class="text-center mb-4">
            <span class="mcd-logo">🍔</span>
            <h2 class="fw-bold" style="color: #db0007;">FoodOrder</h2>
        </div>

        <div class="card auth-card bg-white">
            <div class="card-body p-4">

                <ul class="nav nav-tabs nav-fill mb-4" id="authTab" role="tablist">
                    <li class="nav-item">
                        <button class="nav-link active" id="login-tab" data-bs-toggle="tab" data-bs-target="#login" type="button">Login</button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link" id="register-tab" data-bs-toggle="tab" data-bs-target="#register" type="button">Register</button>
                    </li>
                </ul>

                <div class="tab-content" id="authTabContent">
                    <div class="tab-pane fade show active" id="login">
                        <% if ("invalid".equals(request.getParameter("error"))) { %>
                        <div class="alert alert-danger py-2 small">Invalid Email or Password!</div>
                        <% } %>
                        <form action="../../user" method="post">
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Email Address</label>
                                <input type="email" name="email" class="form-control rounded-3" placeholder="customer@gmail.com" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Password</label>
                                <input type="password" name="password" class="form-control rounded-3" placeholder="******" required>
                            </div>
                            <button type="submit" class="btn btn-mcd w-100 py-2 mt-2">Login to Eat</button>
                        </form>
                    </div>

                    <div class="tab-pane fade" id="register">
                        <form action="../../register" method="post">
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Full Name</label>
                                <input type="text" name="name" class="form-control rounded-3" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Email Address</label>
                                <input type="email" name="email" class="form-control rounded-3" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Password</label>
                                <input type="password" name="password" class="form-control rounded-3" required>
                            </div>
                            <button type="submit" class="btn btn-warning w-100 py-2 mt-2 fw-bold rounded-3">Create Account</button>
                        </form>
                    </div>
                </div>

            </div>
        </div>

        <p class="text-center mt-4 text-muted small">&copy; 2026 FoodOrder System</p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>