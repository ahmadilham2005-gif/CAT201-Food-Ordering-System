package com.food;

import java.math.BigDecimal;
import java.sql.*;
import java.util.*;

public final class Store implements AutoCloseable {
    public record Account(int id, String name, boolean admin) implements java.io.Serializable {}
    public record Food(int id, String name, String description, BigDecimal price, String image, int qty) {
        public BigDecimal subtotal() { return price.multiply(BigDecimal.valueOf(qty)); }
    }
    public record Receipt(String id, String customer, String status, String date, List<Food> items) {}
    public record Basket(long version, List<Food> items) {}

    private final Connection db;

    static Store open() throws SQLException {
        String url = System.getenv("FOOD_DB_URL");
        String user = System.getenv("FOOD_DB_USER");
        String password = System.getenv("FOOD_DB_PASSWORD");
        if (url == null || user == null || password == null || !url.startsWith("jdbc:postgresql://"))
            throw new SQLException("Configure FOOD_DB_URL, FOOD_DB_USER and FOOD_DB_PASSWORD");
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Missing PostgreSQL driver", e);
        }
        var properties = new Properties();
        properties.setProperty("user", user);
        properties.setProperty("password", password);
        properties.setProperty("connectTimeout", "10");
        properties.setProperty("socketTimeout", "30");
        properties.setProperty("ApplicationName", "CAT201");
        Connection db = DriverManager.getConnection(url, properties);
        try {
            db.setSchema("cat201");
            return new Store(db);
        } catch (SQLException e) {
            db.close();
            throw e;
        }
    }

    Store(Connection db) { this.db = db; }

    @Override public void close() throws SQLException { db.close(); }

    private interface Mapper<T> { T read(ResultSet row) throws SQLException; }
    private interface Work<T> { T run() throws SQLException; }

    private <T> T transaction(Work<T> work) throws SQLException {
        db.setAutoCommit(false);
        try {
            T result = work.run();
            db.commit();
            return result;
        } catch (SQLException | RuntimeException e) {
            db.rollback();
            throw e;
        } finally {
            db.setAutoCommit(true);
        }
    }

    private static void bind(PreparedStatement statement, Object... values) throws SQLException {
        for (int i = 0; i < values.length; i++) statement.setObject(i + 1, values[i]);
    }

    private int update(String sql, Object... values) throws SQLException {
        try (var statement = db.prepareStatement(sql)) {
            bind(statement, values);
            return statement.executeUpdate();
        }
    }

    private <T> List<T> query(String sql, Mapper<T> mapper, Object... values) throws SQLException {
        try (var statement = db.prepareStatement(sql)) {
            bind(statement, values);
            try (var rows = statement.executeQuery()) {
                List<T> result = new ArrayList<>();
                while (rows.next()) result.add(mapper.read(rows));
                return result;
            }
        }
    }

    private static void require(boolean ok) {
        if (!ok) throw new IllegalStateException("Data changed. Refresh and try again.");
    }

    void register(String name, String email, String password) throws SQLException {
        update("INSERT INTO users(username,email,password_hash) VALUES(?,?,?)",
                name, email, Passwords.hash(password));
    }

    Account login(String key, String password, boolean admin) throws SQLException {
        String predicate = admin ? "username=? AND account_role='admin'" : "email=?";
        var users = query("SELECT id,username,password_hash,account_role FROM users WHERE " + predicate,
                r -> Passwords.matches(password, r.getString(3))
                        ? new Account(r.getInt(1), r.getString(2), "admin".equals(r.getString(4))) : null, key);
        return users.isEmpty() ? null : users.get(0);
    }

    boolean isAdmin(int id) throws SQLException {
        return !query("SELECT id FROM users WHERE id=? AND account_role='admin'", r -> r.getInt(1), id).isEmpty();
    }

    private static Food food(ResultSet r) throws SQLException {
        return new Food(r.getInt(1), r.getString(2), r.getString(3), r.getBigDecimal(4).setScale(2),
                r.getString(5), r.getInt(6));
    }

    List<Food> menu() throws SQLException {
        return query("SELECT id,name,description,price,image_url,1 FROM food_items ORDER BY id", Store::food);
    }

    void save(int id, String name, String description, BigDecimal price, String image) throws SQLException {
        if (id == 0) {
            update("INSERT INTO food_items(name,description,price,image_url) VALUES(?,?,?,?)",
                    name, description, price, image);
            return;
        }
        transaction(() -> {
            require(update("UPDATE food_items SET name=?,description=?,price=?,image_url=? WHERE id=?",
                    name, description, price, image, id) == 1);
            update("UPDATE users SET cart_version=cart_version+1 WHERE id IN " +
                    "(SELECT user_id FROM cart WHERE food_id=?)", id);
            return null;
        });
    }

    void delete(int id) throws SQLException {
        require(update("DELETE FROM food_items WHERE id=?", id) == 1);
    }

    private List<Food> lines(int uid) throws SQLException {
        return query("SELECT f.id,f.name,f.description,f.price,f.image_url,c.quantity FROM cart c " +
                "JOIN food_items f ON f.id=c.food_id WHERE c.user_id=? ORDER BY f.id", Store::food, uid);
    }

    Basket basket(int uid) throws SQLException {
        long version = query("SELECT cart_version FROM users WHERE id=?", r -> r.getLong(1), uid)
                .stream().findFirst().orElseThrow(IllegalStateException::new);
        return new Basket(version, lines(uid));
    }

    void change(int uid, int food, String action) throws SQLException {
        transaction(() -> {
            // Serialize this user's mutations and invalidate outstanding checkout forms.
            require(update("UPDATE users SET cart_version=cart_version+1 WHERE id=?", uid) == 1);
            int qty = query("SELECT quantity FROM cart WHERE user_id=? AND food_id=?",
                    r -> r.getInt(1), uid, food).stream().findFirst().orElse(0);
            require(qty > 0 || action.equals("add"));
            int next = switch (action) {
                case "add", "inc" -> qty + 1;
                case "dec" -> qty - 1;
                case "remove" -> 0;
                default -> throw new IllegalArgumentException();
            };
            if (next > 99) throw new IllegalArgumentException();
            if (next == 0) update("DELETE FROM cart WHERE user_id=? AND food_id=?", uid, food);
            else if (qty == 0) update("INSERT INTO cart(user_id,food_id,quantity) VALUES(?,?,?)", uid, food, next);
            else update("UPDATE cart SET quantity=? WHERE user_id=? AND food_id=?", next, uid, food);
            return null;
        });
    }

    String checkout(int uid, long version) throws SQLException {
        return transaction(() -> {
            require(update("UPDATE users SET cart_version=cart_version+1 WHERE id=? AND cart_version=?",
                    uid, version) == 1);
            var items = lines(uid);
            require(!items.isEmpty());
            String id = UUID.randomUUID().toString();
            update("INSERT INTO orders(id,user_id) VALUES(?,?)", id, uid);
            for (Food item : items) {
                update("INSERT INTO order_items(order_id,food_id,food_name,unit_price,quantity) VALUES(?,?,?,?,?)",
                        id, item.id(), item.name(), item.price(), item.qty());
            }
            require(update("DELETE FROM cart WHERE user_id=?", uid) == items.size());
            return id;
        });
    }

    List<Receipt> receipts(int uid, String order) throws SQLException {
        Map<String, Receipt> orders = new LinkedHashMap<>();
        String sql = "SELECT i.food_id,i.food_name,NULL,i.unit_price,NULL,i.quantity," +
                "o.id,u.username,o.status,o.created_at FROM orders o JOIN users u ON u.id=o.user_id " +
                "JOIN order_items i ON i.order_id=o.id " +
                (order == null ? "" : "WHERE o.user_id=? AND o.id=? ") +
                "ORDER BY o.created_at DESC,o.id,i.food_id";
        query(sql, r -> {
            String id = r.getString(7);
            Receipt receipt = orders.get(id);
            if (receipt == null) {
                receipt = new Receipt(id, r.getString(8), r.getString(9), r.getString(10), new ArrayList<>());
                orders.put(id, receipt);
            }
            receipt.items().add(food(r));
            return id;
        }, order == null ? new Object[0] : new Object[]{uid, order});
        return List.copyOf(orders.values());
    }

    void finish(String id, String status) throws SQLException {
        if (!Set.of("Completed", "Cancelled").contains(status)) throw new IllegalArgumentException();
        require(update("UPDATE orders SET status=? WHERE id=? AND status='Pending'", status, id) == 1);
    }
}
