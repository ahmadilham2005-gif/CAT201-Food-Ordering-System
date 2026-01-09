<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Food</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-primary shadow mb-4">
    <div class="container-fluid">
        <a class="navbar-brand" href="admin-dashboard.jsp">Admin Panel</a>
        <a class="btn btn-outline-light" href="manage-food.jsp">Cancel</a>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-md-6 mx-auto">
            <div class="card shadow">
                <div class="card-header bg-warning text-dark">
                    <h4>Edit Food Item</h4>
                </div>
                <div class="card-body">

                    <%
                        // 1. GET THE EXISTING DATA
                        String id = request.getParameter("id");
                        String name = "", desc = "", image = "";
                        double price = 0.0;

                        try {
                            Connection con = DBConnection.getConnection();
                            String sql = "SELECT * FROM menu WHERE id = ?";
                            PreparedStatement pst = con.prepareStatement(sql);
                            pst.setInt(1, Integer.parseInt(id));
                            ResultSet rs = pst.executeQuery();

                            if (rs.next()) {
                                name = rs.getString("name");
                                price = rs.getDouble("price");
                                desc = rs.getString("description");
                                image = rs.getString("image_url");
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>

                    <form action="${pageContext.request.contextPath}/EditFoodServlet" method="post">

                        <input type="hidden" name="id" value="<%= id %>">

                        <div class="mb-3">
                            <label class="form-label">Food Name</label>
                            <input type="text" name="name" class="form-control" value="<%= name %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Price (RM)</label>
                            <input type="number" step="0.01" name="price" class="form-control" value="<%= price %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="desc" class="form-control" rows="3"><%= desc %></textarea>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Image Filename</label>
                            <input type="text" name="image" class="form-control" value="<%= image %>">
                        </div>

                        <button type="submit" class="btn btn-warning w-100">Update Food</button>
                    </form>

                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>