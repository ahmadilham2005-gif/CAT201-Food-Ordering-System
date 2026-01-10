<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head><title>Register | FoodOrder</title></head>
<body>
<h2>Create an Account</h2>

<% if ("failed".equals(request.getParameter("error"))) { %>
<p style="color: red;">Registration failed. Please try again.</p>
<% } %>

<form action="../../register" method="post">
    Name: <input type="text" name="name" required><br><br>
    Email: <input type="email" name="email" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <button type="submit">Register</button>
</form>

<p>Already have an account? <a href="login.jsp">Login here</a></p>
</body>
</html>