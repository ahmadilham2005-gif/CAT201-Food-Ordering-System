import java.io.*;
import java.nio.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.connector.*;
import org.apache.coyote.OutputBuffer;

/** Run against an isolated, seeded database. Sends requests through Tomcat without opening a port. */
public class Flow {
    static CoyoteAdapter adapter;
    static int checks;
    static void check(boolean ok, String detail) {
        if (!ok) throw new AssertionError(detail);
        checks++;
    }

    static class Client {
        String cookie = "", token = "", location;
        String visit(String path, int expected, String... fields) throws Exception {
            var req = new org.apache.coyote.Request();
            var res = new org.apache.coyote.Response();
            req.setResponse(res);
            req.scheme().setString("http");
            req.serverName().setString("localhost");
            req.setServerPort(8080);
            req.protocol().setString("HTTP/1.1");
            req.remoteAddr().setString("127.0.0.1");
            req.method().setString(fields.length == 0 || path.endsWith(".jsp") ? "GET" : "POST");
            byte[] uri = ("/food/" + path).getBytes(StandardCharsets.UTF_8);
            req.requestURI().setBytes(uri,0,uri.length);
            if (!cookie.isEmpty()) {
                byte[] bytes = cookie.getBytes(StandardCharsets.US_ASCII);
                req.getMimeHeaders().addValue("cookie").setBytes(bytes,0,bytes.length);
            }
            if (fields.length > 0) req.getParameters().addParameter("csrf",token);
            for (int i=0; i<fields.length; i+=2) req.getParameters().addParameter(fields[i], fields[i+1]);
            ByteArrayOutputStream body = new ByteArrayOutputStream();
            res.setOutputBuffer(new OutputBuffer() {
                public int doWrite(ByteBuffer b) {
                    byte[] data = new byte[b.remaining()];
                    b.get(data);
                    body.writeBytes(data);
                    return data.length;
                }
                public long getBytesWritten() { return body.size(); }
            });
            adapter.service(req, res);
            String html = body.toString(StandardCharsets.UTF_8);
            String setCookie = res.getMimeHeaders().getHeader("Set-Cookie");
            if (setCookie != null) cookie = setCookie.split(";")[0];
            location = res.getMimeHeaders().getHeader("Location");
            Matcher m = Pattern.compile("name='csrf' value='([^']+)'").matcher(html);
            if (m.find()) token = m.group(1);
            check(res.getStatus()==expected, path+" expected "+expected+" got "+res.getStatus()+" "+html.substring(0,Math.min(180,html.length())));
            return html;
        }
    }

    public static void main(String[] args) throws Exception {
        if (!"yes".equals(System.getenv("FOOD_TEST_DISPOSABLE")) ||
                !System.getenv("FOOD_DB_URL").matches("jdbc:postgresql://(localhost|127[.]0[.]0[.]1):[0-9]+/cat201_test"))
            throw new IllegalStateException("Use a disposable test schema. See README.");
        Tomcat server = new Tomcat();
        Path root = Files.createTempDirectory(Path.of("target").toAbsolutePath(),"food-test");
        Files.createDirectories(root.resolve("webapps"));
        server.setBaseDir(root.toString());
        var context = server.addWebapp("/food", Path.of(args[0]).toAbsolutePath().toString());
        ((org.apache.tomcat.util.scan.StandardJarScanner) context.getJarScanner()).setScanManifest(false);
        Connector connector = new Connector();
        connector.setParseBodyMethods("POST");
        connector.setService(server.getService());
        adapter = new CoyoteAdapter(connector);
        try {
            server.start();
            test();
            System.out.println("PASS: " + checks + " checks");
        } finally {
            server.stop();
            server.destroy();
        }
    }
    static void test() throws Exception {
        Client customer = new Client();
        check(customer.visit("user/menu.jsp",200).contains("Classic burger"),"menu");
        customer.visit("user/register.jsp",200);
        check(!customer.token.isEmpty(),"CSRF field");
        String name = "test"+UUID.randomUUID().toString().substring(0,10);
        String email = name+"@example.test";
        String password = UUID.randomUUID().toString();
        customer.visit("register",302,"username",name,"email",email,"password",password);
        customer.visit("user-login",302,"email",email,"password",password);
        check(customer.visit("user/menu.jsp",200).contains(name),"signed in");
customer.visit("admin/view-orders.jsp",403);
        customer.visit("AddFoodServlet",403,"foodName","No access");
        customer.visit("CheckoutServlet",405);
        String empty = customer.visit("user/cart.jsp",200);
        check(!empty.contains("Place order"),"empty cart");
        customer.visit("CheckoutServlet",409,"version","0");
        customer.visit("CartServlet",400,"action","add","id","bad");
        String token = customer.token;
        customer.token = "invalid";
        customer.visit("CartServlet",403,"action","add","id","1");
        customer.token = token;

        Client manager = new Client();
        String admin = "admin"+name;
        manager.visit("user/register.jsp",200);
        manager.visit("register",302,"username",admin,"email",admin+"@example.test","password",password);
        Class.forName(System.getProperty("test.driver", "org.postgresql.Driver"));
        try (var db = java.sql.DriverManager.getConnection(System.getenv("FOOD_DB_URL"),
                System.getenv("FOOD_TEST_OWNER"), System.getenv("FOOD_TEST_OWNER_PASSWORD"));
             var promote = db.prepareStatement("UPDATE cat201.users SET account_role='admin' WHERE username=?");
             var demote = db.prepareStatement("UPDATE cat201.users SET account_role='user' WHERE username=?")) {
            promote.setString(1,admin);
            demote.setString(1,admin);
            check(promote.executeUpdate()==1,"test admin created");
            try {
                manager.visit("AdminLoginServlet",302,"username",admin,"password",password);
                manager.visit("admin/admin-dashboard.jsp",200);
                manager.visit("admin/add-food.jsp",200);
                manager.visit("AddFoodServlet",400,"foodName","Test","imageUrl","burger.jpg","price","-1");
                manager.visit("AddFoodServlet",302,"foodName","A & B","imageUrl","burger.jpg","price","8.10");
                String menu = manager.visit("admin/manage-food.jsp",200);
                check(menu.contains("A &amp; B"),"menu encoding");
                String item = extract(menu.substring(menu.lastIndexOf("A &amp; B")),"edit-food.jsp\\?id=([0-9]+)");
                manager.visit("EditFoodServlet",302,"id",item,"foodName","QA burger","imageUrl","burger.jpg","price","9.00");
                check(manager.visit("admin/manage-food.jsp",200).contains("QA burger"),"food edited");
                manager.visit("DeleteFoodServlet",302,"id",item);
                check(!manager.visit("admin/manage-food.jsp",200).contains("QA burger"),"food deleted");
                customer.visit("CartServlet",302,"action","add","id","1");
                manager.visit("CartServlet",409,"action","remove","id","1");
                customer.visit("CartServlet",302,"action","inc","id","1");
                customer.visit("CartServlet",302,"action","add","id","2");
                String cart = customer.visit("user/cart.jsp",200);
                check(cart.contains("39.30"),"grand total");
                check(cart.indexOf("Place order")==cart.lastIndexOf("Place order") && cart.contains("Place order"),"one checkout");
                String version = extract(cart,"name=\"version\" value=\"([0-9]+)\"");
                customer.visit("CheckoutServlet",409,"version","1");
                customer.visit("CheckoutServlet",302,"version",version);
                String order = extract(customer.location,"id=([a-f0-9-]+)");
                customer.visit("CheckoutServlet",409,"version",version);
                check(customer.visit("user/cart.jsp",200).contains("cart is empty"),"cart cleared");
                check(customer.visit("user/order-success.jsp",200,"id",order).contains("39.30"),"receipt");
                manager.visit("user/order-success.jsp",409,"id",order);
                String orders = manager.visit("admin/view-orders.jsp",200);
                check(orders.contains(order) && orders.contains(name),"admin order history");
                manager.visit("UpdateOrderServlet",400,"id",order,"status","Unknown");
                manager.visit("UpdateOrderServlet",302,"id",order,"status","Completed");
                manager.visit("UpdateOrderServlet",409,"id",order,"status","Cancelled");
                check(customer.visit("user/order-success.jsp",200,"id",order).contains("Completed"),"status saved");
                customer.visit("LogoutServlet",302,"logout","1");
                customer.visit("user/cart.jsp",302);
            } finally {
                demote.executeUpdate();
            }
            manager.visit("admin/view-orders.jsp",403);
        }
    }

    static String extract(String text,String pattern) {
        Matcher matcher = Pattern.compile(pattern).matcher(text);
        check(matcher.find(),"Missing field: "+pattern);
        return matcher.group(1);
    }
}
