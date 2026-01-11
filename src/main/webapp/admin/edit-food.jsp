<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String id = request.getParameter("id");
    String name="", price="", image="", cat="", desc="";

    try {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM menu WHERE id = ?";
        PreparedStatement pst = con.prepareStatement(sql);
        pst.setInt(1, Integer.parseInt(id));
        ResultSet rs = pst.executeQuery();

        if(rs.next()) {
            name = rs.getString("name");
            price = rs.getString("price");
            image = rs.getString("image");
            cat = rs.getString("category");
            desc = rs.getString("description");
        }
        con.close();
    } catch (Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Food | Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #27251f !important; }
        .btn-mcd-red { background-color: #db0007; color: white; font-weight: bold; }
    </style>
</head>
<body>

<nav class="navbar navbar-dark shadow mb-5">
    <div class="container"><a class="navbar-brand fw-bold" href="manage-food.jsp">🍔 FoodOrder Admin</a></div>
</nav>

<div class="container">
    <div class="card shadow-sm mx-auto" style="max-width: 600px; border-radius: 15px; border: none;">
        <div class="card-header bg-white pt-4 border-0 text-center"><h3 class="fw-bold">Edit Food Item</h3></div>
        <div class="card-body p-4">
            <form action="${pageContext.request.contextPath}/UpdateFoodServlet" method="post">
                <input type="hidden" name="foodId" value="<%= id %>">

                <div class="mb-3">
                    <label class="form-label fw-bold small">Food Name</label>
                    <input type="text" name="foodName" class="form-control" value="<%= name %>" required>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold small">Price (RM)</label>
                        <input type="number" step="0.01" name="foodPrice" class="form-control" value="<%= price %>" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold small">Category</label>
                        <select name="foodCategory" class="form-select">
                            <option value="Burgers" <%= cat.equals("Burgers") ? "selected" : "" %>>Burgers</option>
                            <option value="Drinks" <%= cat.equals("Drinks") ? "selected" : "" %>>Drinks</option>
                            <option value="Desserts" <%= cat.equals("Desserts") ? "selected" : "" %>>Desserts</option>
                            <option value="Breakfast" <%= cat.equals("Breakfast") ? "selected" : "" %>>Breakfast</option>
                        </select>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold small">Image Filename</label>
                    <input type="text" name="foodImage" class="form-control" value="<%= image %>">
                </div>

                <div class="mb-4">
                    <label class="form-label fw-bold small">Description</label>
                    <textarea name="foodDesc" class="form-control" rows="3"><%= desc %></textarea>
                </div>

                <button type="submit" class="btn btn-mcd-red w-100 py-2">Update Food Item</button>
                <a href="manage-food.jsp" class="btn btn-light w-100 mt-2 border">Cancel</a>
            </form>
        </div>
    </div>
</div>

</body>
</html>