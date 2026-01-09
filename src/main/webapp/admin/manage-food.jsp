<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // 1. FETCH ALL DATA ONCE
    // We store it in a list so we can loop through it multiple times (once for each table)
    ArrayList<HashMap<String, String>> allFood = new ArrayList<>();

    try {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM menu ORDER BY id DESC";
        PreparedStatement pst = con.prepareStatement(sql);
        ResultSet rs = pst.executeQuery();

        while(rs.next()) {
            HashMap<String, String> item = new HashMap<>();
            item.put("id", String.valueOf(rs.getInt("id")));
            item.put("name", rs.getString("name"));
            item.put("price", String.valueOf(rs.getDouble("price")));
            item.put("desc", rs.getString("description"));
            item.put("image", rs.getString("image_url"));
            // Handle null category
            String cat = rs.getString("category");
            item.put("category", (cat != null) ? cat : "Other");

            allFood.add(item);
        }
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Food Items</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-primary shadow">
    <div class="container-fluid">
        <a class="navbar-brand" href="admin-dashboard.jsp">Admin Panel</a>
        <a class="btn btn-outline-light btn-sm" href="admin-dashboard.jsp">Back to Dashboard</a>
    </div>
</nav>

<div class="container mt-4 mb-5">

    <div class="card shadow mb-5">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0">Add New Food</h5>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/AddFoodServlet" method="post">
                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label class="form-label">Food Name</label>
                        <input type="text" name="foodName" class="form-control" placeholder="e.g. Beef Burger" required>
                    </div>
                    <div class="col-md-2 mb-3">
                        <label class="form-label">Price (RM)</label>
                        <input type="number" step="0.01" name="foodPrice" class="form-control" placeholder="0.00" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label">Category</label>
                        <select name="foodCategory" class="form-select">
                            <option value="Burgers">Burgers</option>
                            <option value="Drinks">Drinks</option>
                            <option value="Desserts">Desserts</option>
                            <option value="Breakfast">Breakfast</option>
                        </select>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Image Filename</label>
                        <input type="text" name="foodImage" class="form-control" placeholder="e.g. burger.jpg">
                    </div>
                    <div class="col-12 mb-3">
                        <label class="form-label">Description</label>
                        <input type="text" name="foodDesc" class="form-control" placeholder="Short description...">
                    </div>
                </div>
                <button type="submit" class="btn btn-success w-100">Add to Menu</button>
            </form>
        </div>
    </div>

    <%!
        void printTable(javax.servlet.jsp.JspWriter out, ArrayList<HashMap<String, String>> list, String categoryName, String contextPath) throws java.io.IOException {
            out.println("<h3 class='mt-4 text-primary border-bottom border-2 border-primary d-inline-block'>" + categoryName + "</h3>");
            out.println("<div class='card shadow-sm mb-4'><div class='card-body p-0'>");
            out.println("<table class='table table-striped table-hover mb-0 align-middle'>");
            out.println("<thead class='table-dark'><tr><th>ID</th><th>Image</th><th>Name</th><th>Price</th><th>Description</th><th>Action</th></tr></thead>");
            out.println("<tbody>");

            boolean found = false;
            for(HashMap<String, String> item : list) {
                if(item.get("category").equalsIgnoreCase(categoryName)) {
                    found = true;
                    out.println("<tr>");
                    out.println("<td>" + item.get("id") + "</td>");
                    out.println("<td><span class='badge bg-secondary'>" + item.get("image") + "</span></td>");
                    out.println("<td class='fw-bold'>" + item.get("name") + "</td>");
                    out.println("<td>RM " + item.get("price") + "</td>");
                    out.println("<td>" + item.get("desc") + "</td>");
                    out.println("<td>");
                    // Edit Button
                    out.println("<a href='edit-food.jsp?id=" + item.get("id") + "' class='btn btn-warning btn-sm me-1'>Edit</a>");
                    // Delete Button
                    out.println("<a href='" + contextPath + "/DeleteFoodServlet?id=" + item.get("id") + "' class='btn btn-danger btn-sm' onclick=\"return confirm('Delete item?');\">Delete</a>");
                    out.println("</td>");
                    out.println("</tr>");
                }
            }

            if(!found) {
                out.println("<tr><td colspan='6' class='text-center text-muted'>No items in this category yet.</td></tr>");
            }

            out.println("</tbody></table></div></div>");
        }
    %>

    <%
        String path = request.getContextPath();
        printTable(out, allFood, "Burgers", path);
        printTable(out, allFood, "Drinks", path);
        printTable(out, allFood, "Desserts", path);
        printTable(out, allFood, "Breakfast", path);
    %>

</div>

</body>
</html>