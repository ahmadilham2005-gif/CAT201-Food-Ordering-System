<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String id = request.getParameter("id");
    String name = "";
    double price = 0.0;
    String desc = "";
    String image = "";

    try (Connection con = com.food.dao.DBConnection.getConnection()) {
        PreparedStatement pst = con.prepareStatement("SELECT * FROM food_items WHERE id = ?");
        pst.setInt(1, Integer.parseInt(id));
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            price = rs.getDouble("price");
            desc = rs.getString("description");
            image = rs.getString("image_url");
        }
    } catch (Exception e) {
        // Log error safely
    }
%>
<!DOCTYPE html>
<html>
<head><title>Edit Food</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow mx-auto" style="max-width: 500px;">
        <div class="card-header bg-warning">Edit Food ID: <%= id %></div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/EditFoodServlet" method="post">
                <input type="hidden" name="id" value="<%= id %>">
                <div class="mb-3">
                    <label>Name</label>
                    <input type="text" name="name" class="form-control" value="<%= name %>">
                </div>
                <div class="mb-3">
                    <label>Price</label>
                    <input type="number" step="0.01" name="price" class="form-control" value="<%= price %>">
                </div>
                <div class="mb-3">
                    <label>Description</label>
                    <textarea name="desc" class="form-control"><%= desc %></textarea>
                </div>
                <div class="mb-3">
                    <label>Image Filename</label>
                    <input type="text" name="image" class="form-control" value="<%= image %>">
                </div>
                <button type="submit" class="btn btn-primary w-100">Update Item</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>