<%@ page contentType="text/html;charset=UTF-8" import="java.util.*,java.math.BigDecimal,com.food.Store.*" %>
<%!
    private static String h(Object value) {
        return Objects.toString(value, "").replace("&","&amp;").replace("<","&lt;")
                .replace(">","&gt;").replace("\"","&quot;").replace("'","&#39;");
    }
    private static BigDecimal total(List<Food> items) {
        return items.stream().map(Food::subtotal).reduce(BigDecimal.ZERO, BigDecimal::add);
    }
%>
<%
String base = request.getContextPath();
String path = (String) request.getAttribute("pagePath");
Account user = (Account) session.getAttribute("account");
String csrf = "<input type='hidden' name='csrf' value='" + h(session.getAttribute("csrf")) + "'>";
boolean admin = path.startsWith("/admin/");
%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>FoodOrder | CAT201</title>
<link rel="stylesheet" href="<%=base%>/css/style.css">
</head>
<body>
<header><nav>
<a class="brand" href="<%=base%>/user/menu.jsp">FoodOrder</a>
<% if (user == null) { %>
<a href="<%=base%>/admin/admin-login.jsp">Admin</a>
<a href="<%=base%>/user/login.jsp">Sign in</a>
<a class="button" href="<%=base%>/user/register.jsp">Register</a>
<% } else { %>
<span><%=h(user.name())%></span>
<% if (user.admin()) { %><a href="<%=base%>/admin/admin-dashboard.jsp">Dashboard</a><% } %>
<a href="<%=base%>/user/cart.jsp">Cart</a>
<form method="post" action="<%=base%>/LogoutServlet"><%=csrf%><button class="quiet">Sign out</button></form>
<% } %>
</nav></header>
<main>
<% if (request.getAttribute("problem") != null) { %>
<section><h1>Request unsuccessful</h1><p role="alert"><%=h(request.getAttribute("problem"))%></p>
<a href="<%=base%>/user/menu.jsp">Return to menu</a></section>
<% } else if (path.endsWith("login.jsp") || path.endsWith("register.jsp")) {
    boolean create = path.endsWith("register.jsp");
    String action = create ? "/register" : admin ? "/AdminLoginServlet" : "/user-login";
%>
<section class="narrow">
<h1><%=create ? "Create account" : admin ? "Admin sign in" : "Sign in"%></h1>
<% if (request.getParameter("failed") != null) { %><p role="alert">Incorrect login details.</p><% } %>
<% if (request.getParameter("registered") != null) { %><p>Account created. Sign in to order.</p><% } %>
<form class="fields" method="post" action="<%=base+action%>"><%=csrf%>
<% if (create || admin) { %><label>Username<input name="username" maxlength="60" required></label><% } %>
<% if (!admin) { %><label>Email<input type="email" name="email" maxlength="254" required></label><% } %>
<label>Password <%=create ? "(12–128 characters)" : ""%>
<input type="password" name="password" minlength="<%=create ? 12 : 1%>" maxlength="128" required></label>
<button><%=create ? "Register" : "Sign in"%></button>
</form></section>
<% } else if (path.endsWith("admin-dashboard.jsp")) { %>
<h1>Admin dashboard</h1>
<div class="row"><a class="button" href="add-food.jsp">Add food</a>
<a class="button" href="manage-food.jsp">Manage menu</a>
<a class="button" href="view-orders.jsp">View orders</a></div>
<% } else if (request.getAttribute("menu") != null) {
    List<Food> menu = (List<Food>) request.getAttribute("menu");
%>
<h1><%=admin ? "Manage menu" : "Our menu"%></h1>
<% if (admin) { %><p><a href="add-food.jsp">+ Add food</a></p><% } %>
<% if (menu.isEmpty()) { %><p>No food available yet.</p><% } %>
<div class="grid">
<% for (Food item : menu) { %>
<article>
<img src="<%=base%>/img/<%=h(item.image())%>" alt="<%=h(item.name())%>">
<div class="body"><h2><%=h(item.name())%></h2><p><%=h(item.description())%></p>
<div class="row"><strong>RM <%=item.price()%></strong>
<% if (admin) { %>
<a href="edit-food.jsp?id=<%=item.id()%>">Edit</a>
<form method="post" action="<%=base%>/DeleteFoodServlet"><%=csrf%>
<button class="quiet" name="id" value="<%=item.id()%>">Delete</button></form>
<% } else if (user != null) { %>
<form method="post" action="<%=base%>/CartServlet"><%=csrf%>
<input type="hidden" name="id" value="<%=item.id()%>"><button name="action" value="add">Add to cart</button></form>
<% } else { %><a href="login.jsp">Sign in to order</a><% } %>
</div></div></article>
<% } %></div>
<% } else if (path.endsWith("food.jsp")) {
    Food item = (Food) request.getAttribute("item");
    boolean edit = item != null;
%>
<section class="narrow"><h1><%=edit ? "Edit food" : "Add food"%></h1>
<form class="fields" method="post" action="<%=base%>/<%=edit ? "Edit" : "Add"%>FoodServlet"><%=csrf%>
<% if (edit) { %><input type="hidden" name="id" value="<%=item.id()%>"><% } %>
<label>Name<input name="foodName" maxlength="100" required value="<%=edit ? h(item.name()) : ""%>"></label>
<label>Price (RM)<input type="number" min="0.01" max="99999999.99" step="0.01" name="price" required value="<%=edit ? item.price() : ""%>"></label>
<label>Description<textarea name="description" maxlength="500"><%=edit ? h(item.description()) : ""%></textarea></label>
<label>Image<select name="imageUrl">
<% for (String resource : new TreeSet<String>(application.getResourcePaths("/img/"))) {
    String file = resource.substring(5);
    if (!file.matches("[a-zA-Z0-9_-]+[.](jpg|png|webp)")) continue;
%><option value="<%=h(file)%>" <%=edit && file.equals(item.image()) ? "selected" : ""%>><%=h(file)%></option>
<% } %></select></label>
<button>Save food</button></form></section>
<% } else if (path.endsWith("cart.jsp")) {
    Basket cart = (Basket) request.getAttribute("basket");
%>
<h1>Your cart</h1>
<% if (cart.items().isEmpty()) { %><p>Your cart is empty. <a href="menu.jsp">Browse menu</a></p>
<% } else { %><section>
<% for (Food item : cart.items()) { %>
<div class="line"><strong><%=h(item.name())%></strong>
<form class="row" method="post" action="<%=base%>/CartServlet"><%=csrf%>
<input type="hidden" name="id" value="<%=item.id()%>">
<button name="action" value="dec" aria-label="Decrease quantity">−</button>
<%=item.qty()%>
<button name="action" value="inc" aria-label="Increase quantity">+</button>
<button name="action" value="remove" class="quiet">Remove</button>
</form><span>RM <%=item.subtotal()%></span></div>
<% } %>
<div class="line"><strong>Total RM <%=total(cart.items())%></strong>
<form method="post" action="<%=base%>/CheckoutServlet"><%=csrf%>
<input type="hidden" name="version" value="<%=cart.version()%>"><button>Place order</button>
</form></div></section>
<% } %>
<% } else if (request.getAttribute("orders") != null) {
    List<Receipt> orders = (List<Receipt>) request.getAttribute("orders");
%>
<h1><%=admin ? "Orders" : "Order receipt"%></h1>
<% if (orders.isEmpty()) { %><p>No orders yet.</p><% } %>
<% for (Receipt receipt : orders) { %>
<section><h2><%=h(receipt.customer())%> · <%=h(receipt.status())%></h2>
<p><%=h(receipt.date())%> · Order <%=h(receipt.id())%></p>
<% for (Food item : receipt.items()) { %>
<div class="line"><span><%=item.qty()%> × <%=h(item.name())%></span><span>RM <%=item.subtotal()%></span></div>
<% } %>
<div class="line"><strong>Total RM <%=total(receipt.items())%></strong>
<% if (admin && receipt.status().equals("Pending")) { %>
<form class="row" method="post" action="<%=base%>/UpdateOrderServlet"><%=csrf%>
<input type="hidden" name="id" value="<%=h(receipt.id())%>">
<button name="status" value="Completed">Complete</button>
<button name="status" value="Cancelled" class="quiet">Cancel order</button>
</form><% } %></div></section>
<% } } %>
</main></body></html>
