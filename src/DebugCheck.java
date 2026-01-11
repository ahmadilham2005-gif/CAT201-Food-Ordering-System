import db.DBConnection;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class DebugCheck {
    public static void main(String[] args) {
        System.out.println("🔍 STARTING DATABASE DIAGNOSTIC...");

        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) {
                System.out.println("❌ ERROR: Connection is NULL. Check your password in DBConnection.java");
                return;
            }
            System.out.println("✅ Database Connected Successfully.");

            // Check 1: Does the table exist?
            System.out.println("... Checking 'Users' table ...");
            Statement stmt = conn.createStatement();

            // Try to count rows
            ResultSet rsCount = stmt.executeQuery("SELECT COUNT(*) FROM Users");
            if (rsCount.next()) {
                int count = rsCount.getInt(1);
                System.out.println("📊 Total Users Found: " + count);

                if (count == 0) {
                    System.out.println("⚠️ PROBLEM FOUND: The table exists, but it is EMPTY.");
                    System.out.println("   -> Solution: Go back to IntelliJ Database Console and run the INSERT command again.");
                    System.out.println("   -> Don't forget to run: COMMIT;");
                }
            }

            // Check 2: List all emails (To check for typos)
            System.out.println("\n... Listing all valid emails in Database ...");
            ResultSet rsUsers = stmt.executeQuery("SELECT user_id, email, password_hash FROM Users");
            while (rsUsers.next()) {
                System.out.println("   👤 User ID: " + rsUsers.getInt("user_id"));
                System.out.println("      Email: '" + rsUsers.getString("email") + "'");
                System.out.println("      Pass:  '" + rsUsers.getString("password_hash") + "'");
                System.out.println("      ----------------");
            }

        } catch (Exception e) {
            System.out.println("❌ CRITICAL ERROR:");
            e.printStackTrace();
        }
    }
}