import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class Database {
    public static void main(String[] args) {
        // --- CONFIGURATION ---
        // 1. Database Connection String (Check if your SID is 'xe' or 'orcl')
        // For Oracle 18c XE, it is usually "xe". For Enterprise, "orcl".
        String url = "jdbc:oracle:thin:@localhost:1521:xe";

        // 2. Your Database Username (usually 'system' or 'sys as sysdba')
        String user = "system";

        // 3. Your Database Password (The one you type to login to Oracle)
        String password = "Arepp";

        try {
            // Load the Oracle JDBC Driver
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Attempt Connection
            System.out.println("Connecting to database...");
            Connection conn = DriverManager.getConnection(url, user, password);
            System.out.println("Connection Successful! ✅");

            // Run a simple test query
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM Users");

            while (rs.next()) {
                System.out.println("User Found: " + rs.getString("full_name"));
            }

            conn.close();
        } catch (ClassNotFoundException e) {
            System.out.println("ERROR: Oracle JDBC Driver not found! See Part B instructions.");
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("ERROR: Connection Failed.");
            e.printStackTrace();
        }
    }
}