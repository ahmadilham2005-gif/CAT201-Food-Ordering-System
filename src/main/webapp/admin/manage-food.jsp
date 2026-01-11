<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.DBConnection" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    ArrayList<HashMap<String, String>> allFood = new ArrayList<>();
    try {
        Connection con = DBConnection.getConnection();
        // Updated to use 'image' column from your DB
        String sql = "SELECT * FROM menu ORDER BY id DESC";
        PreparedStatement pst = con.prepareStatement(sql);
        ResultSet rs = pst.executeQuery();

        while(rs.next()) {
            HashMap<String, String> item = new HashMap<>();
            item.put("id", String.valueOf(rs.getInt("id")));
            item.put("name", rs.getString("name"));
            item.put("price", String.format("%.2f", rs.getDouble("price")));
            item.put("desc", rs.getString("description"));
            item.put("image", rs.getString("image")); // Matches your table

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
    <title>Manage Menu | FoodOrder Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: #27251f !important; }
        .card { border: none; border-radius: 15px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        .btn-mcd-red { background-color: #db0007; color: white; font-weight: bold; border-radius: 8px; }
        .btn-mcd-red:hover { background-color: #b30006; color: white; }
        .btn-mcd-yellow { background-color: #ffbc0d; color: #27251f; font-weight: bold; border-radius: 8px; }
        .table-dark { background-color: #27251f !important; }
        .food-thumb { width: 50px; height: 50px; object-fit: cover; border-radius: 5px; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark shadow sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">🍔 FoodOrder Admin</a>
        <div class="d-flex">
            <a href="admin-dashboard.jsp" class="btn btn-outline-light btn-sm me-2">Dashboard</a>
            <a href="../../logout" class="btn btn-outline-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="card mb-5">
        <div class="card-header bg-white border-0 pt-4">
            <h4 class="fw-bold text-danger mb-0">Add New Food Item</h4>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/AddFoodServlet" method="post">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label fw-bold small">Food Name</label>
                        <input type="text" name="foodName" class="form-control" required>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label fw-bold small">Price (RM)</label>
                        <input type="number" step="0.01" name="foodPrice" class="form-control" required>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold small">Category</label>
                        <select name="foodCategory" class="form-select">
                            <option value="Burgers">Burgers</option>
                            <option value="Drinks">Drinks</option>
                            <option value="Desserts">Desserts</option>
                            <option value="Breakfast">Breakfast</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold small">Image Filename</label>
                        <input type="text" name="foodImage" class="form-control" placeholder="burger.png">
                    </div>
                    <div class="col-12">
                        <label class="form-label fw-bold small">Description</label>
                        <textarea name="foodDesc" class="form-control" rows="2"></textarea>
                    </div>
                </div>
                <button type="submit" class="btn btn-mcd-red w-100 mt-4 py-2">Save to Menu</button>
            </form>
        </div>
    </div>

    <%!
        // FIX: Using jakarta.servlet.jsp.JspWriter for Tomcat 10.1 compatibility
        void printTable(jakarta.servlet.jsp.JspWriter out, ArrayList<HashMap<String, String>> list, String categoryName, String contextPath) throws java.io.IOException {
            out.println("<h3 class='fw-bold mb-3 mt-4 text-dark'>" + categoryName + "</h3>");
            out.println("<div class='card shadow-sm mb-5'><div class='table-responsive'>");
            out.println("<table class='table align-middle mb-0'>");
            out.println("<thead class='table-dark'><tr><th>Image</th><th>Name</th><th>Price</th><th>Action</th></tr></thead><tbody>");

            boolean found = false;
            for(HashMap<String, String> item : list) {
                if(item.get("category").equalsIgnoreCase(categoryName)) {
                    found = true;
                    out.println("<tr>");
                    out.println("<td><img src='../../img/" + item.get("image") + "' class='food-thumb'></td>");
                    out.println("<td class='fw-bold'>" + item.get("name") + "</td>");
                    out.println("<td class='text-danger fw-bold'>RM " + item.get("price") + "</td>");
                    out.println("<td>");
                    out.println("<a href='edit-food.jsp?id=" + item.get("id") + "' class='btn btn-light btn-sm me-1 border'>Edit</a>");
                    out.println("<a href='" + contextPath + "/DeleteFoodServlet?id=" + item.get("id") + "' class='btn btn-outline-danger btn-sm' onclick=\"return confirm('Delete?');\">Delete</a>");
                    out.println("</td></tr>");
                }
            }
            if(!found) out.println("<tr><td colspan='4' class='text-center py-4 text-muted'>No items found.</td></tr>");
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