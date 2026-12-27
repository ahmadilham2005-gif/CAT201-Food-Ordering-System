package com.food;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.*;
import com.food.Store.Account;

@WebServlet({"/user/menu.jsp", "/user/login.jsp", "/user/register.jsp", "/user/cart.jsp",
        "/user/order-success.jsp", "/admin/admin-login.jsp", "/admin/admin-dashboard.jsp",
        "/admin/manage-food.jsp", "/admin/add-food.jsp", "/admin/edit-food.jsp", "/admin/view-orders.jsp",
        "/register", "/user-login", "/AdminLoginServlet", "/LogoutServlet", "/CartServlet",
        "/CheckoutServlet", "/AddFoodServlet", "/EditFoodServlet", "/DeleteFoodServlet", "/UpdateOrderServlet"})
public class FoodServlet extends HttpServlet {
    private static final Set<String> ADMIN_ACTIONS = Set.of("/AddFoodServlet", "/EditFoodServlet",
            "/DeleteFoodServlet", "/UpdateOrderServlet");
    private static final Set<String> PUBLIC = Set.of("/user/menu.jsp", "/user/login.jsp", "/user/register.jsp",
            "/admin/admin-login.jsp", "/register", "/user-login", "/AdminLoginServlet");

    private static String field(HttpServletRequest req, String key, int limit) {
        String value = req.getParameter(key);
        if (value == null || value.isBlank() || value.length() > limit) throw new IllegalArgumentException();
        return key.equals("password") ? value : value.strip();
    }

    private static int id(HttpServletRequest req) {
        int value = Integer.parseInt(field(req, "id", 9));
        if (value <= 0) throw new IllegalArgumentException();
        return value;
    }

    private static String email(HttpServletRequest req) {
        String email = field(req, "email", 254).toLowerCase(Locale.ROOT);
        if (!email.matches("[^\\s@]+@[^\\s@]+\\.[^\\s@]+")) throw new IllegalArgumentException();
        return email;
    }

    private static void redirect(HttpServletRequest req, HttpServletResponse res, String url) throws IOException {
        res.sendRedirect(req.getContextPath() + url);
    }

    @Override protected void service(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        res.setHeader("Cache-Control", "no-store");
        res.setHeader("X-Content-Type-Options", "nosniff");
        res.setHeader("Content-Security-Policy", "default-src 'self'; frame-ancestors 'none'; form-action 'self'; base-uri 'none'");
        var session = req.getSession();
        if (session.getAttribute("csrf") == null) session.setAttribute("csrf", UUID.randomUUID().toString());
        String path = req.getServletPath();
        boolean post = req.getMethod().equals("POST");
        if ((!post && !req.getMethod().equals("GET")) || post == path.endsWith(".jsp")) {
            res.sendError(405);
            return;
        }
        if (post && !session.getAttribute("csrf").equals(req.getParameter("csrf"))) {
            res.sendError(403);
            return;
        }
        Account account = (Account) session.getAttribute("account");
        boolean admin = path.startsWith("/admin/") || ADMIN_ACTIONS.contains(path);
        if (!PUBLIC.contains(path)) {
            if (account == null) {
                if (post) res.sendError(403);
                else redirect(req, res, admin ? "/admin/admin-login.jsp" : "/user/login.jsp");
                return;
            }
            if (admin && !account.admin()) { res.sendError(403); return; }
        }
        if (path.equals("/LogoutServlet")) {
            session.invalidate();
            redirect(req, res, "/user/menu.jsp");
            return;
        }
        try {
            if (!post && PUBLIC.contains(path) && !path.equals("/user/menu.jsp")) {
                view(req, res);
                return;
            }
            try (Store store = Store.open()) {
                if (admin && !PUBLIC.contains(path) && !store.isAdmin(account.id())) {
                    res.sendError(403);
                    return;
                }
                if (post) redirect(req, res, submit(req, store, account, path));
                else {
                    load(req, store, account, path);
                    view(req, res);
                }
            }
        } catch (IllegalArgumentException e) {
            error(req, res, 400, "Check your details, quantities and prices, then try again.");
        } catch (IllegalStateException e) {
            error(req, res, 409, "That item or order has changed. Refresh the page and try again.");
        } catch (SQLException e) {
            String code = e.getSQLState();
            if ("23505".equals(code) || "23503".equals(code) || "40001".equals(code) || "40P01".equals(code)) {
                error(req, res, 409, path.equals("/register") ? "Username or email already registered."
                        : "Item missing or still in a cart. Refresh before trying again.");
            } else {
                log("Database operation failed, SQL code " + code);
                error(req, res, 503, "The database is unavailable. Check your order before retrying.");
            }
        }
    }

    private void view(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setAttribute("pagePath", req.getServletPath());
        req.getRequestDispatcher("/WEB-INF/shop.jsp").forward(req, res);
    }

    private void error(HttpServletRequest req, HttpServletResponse res, int code, String message)
            throws ServletException, IOException {
        res.setStatus(code);
        req.setAttribute("problem", message);
        view(req, res);
    }

    private void load(HttpServletRequest req, Store store, Account user, String path) throws SQLException {
        switch (path) {
            case "/user/menu.jsp", "/admin/manage-food.jsp" -> req.setAttribute("menu", store.menu());
            case "/admin/edit-food.jsp" -> {
                int item = id(req);
                req.setAttribute("item", store.menu().stream().filter(f -> f.id() == item)
                        .findFirst().orElseThrow(IllegalStateException::new));
            }
            case "/user/cart.jsp" -> req.setAttribute("basket", store.basket(user.id()));
            case "/admin/view-orders.jsp" -> req.setAttribute("orders", store.receipts(user.id(), null));
            case "/user/order-success.jsp" -> {
                var orders = store.receipts(user.id(), field(req, "id", 36));
                if (orders.isEmpty()) throw new IllegalStateException();
                req.setAttribute("orders", orders);
            }
        }
    }

    private String submit(HttpServletRequest req, Store store, Account user, String path) throws SQLException {
        switch (path) {
            case "/register" -> {
                String password = field(req, "password", 128);
                if (password.length() < 12) throw new IllegalArgumentException();
                store.register(field(req, "username", 60), email(req), password);
                return "/user/login.jsp?registered=1";
            }
            case "/user-login", "/AdminLoginServlet" -> {
                boolean admin = path.equals("/AdminLoginServlet");
                Account account = store.login(admin ? field(req, "username", 60) : email(req),
                        field(req, "password", 128), admin);
                if (account == null)
                    return (admin ? "/admin/admin-login.jsp" : "/user/login.jsp") + "?failed=1";
                req.getSession().invalidate();
                req.getSession(true).setAttribute("account", account);
                return admin ? "/admin/admin-dashboard.jsp" : "/user/menu.jsp";
            }
            case "/CartServlet" -> {
                store.change(user.id(), id(req), field(req, "action", 6));
                return "/user/cart.jsp";
            }
            case "/CheckoutServlet" -> {
                String order = store.checkout(user.id(), Long.parseLong(field(req, "version", 18)));
                return "/user/order-success.jsp?id=" + order;
            }
            case "/UpdateOrderServlet" -> {
                store.finish(field(req, "id", 36), field(req, "status", 12));
                return "/admin/view-orders.jsp";
            }
            case "/DeleteFoodServlet" -> store.delete(id(req));
            case "/AddFoodServlet", "/EditFoodServlet" -> {
                String amount = field(req, "price", 11);
                if (!amount.matches("[0-9]{1,8}(\\.[0-9]{1,2})?")) throw new IllegalArgumentException();
                BigDecimal price = new BigDecimal(amount);
                String image = field(req, "imageUrl", 150);
                if (price.signum() <= 0 || !image.matches("[a-zA-Z0-9_-]+\\.(jpg|png|webp)")
                        || getServletContext().getResourcePaths("/img/") == null
                        || !getServletContext().getResourcePaths("/img/").contains("/img/" + image))
                    throw new IllegalArgumentException();
                String desc = Objects.toString(req.getParameter("description"), "").strip();
                if (desc.length() > 500) throw new IllegalArgumentException();
                store.save(path.equals("/AddFoodServlet") ? 0 : id(req), field(req, "foodName", 100),
                        desc, price, image);
            }
            default -> throw new IllegalArgumentException();
        }
        return "/admin/manage-food.jsp";
    }
}
