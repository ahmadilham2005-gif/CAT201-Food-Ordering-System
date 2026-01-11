import db.MenuDAO;
import db.OrderDAO;
import db.UserDAO;
import java.util.Scanner;

public class Main {
    // We store the logged-in user's ID here
    private static int loggedInUserId = -1;

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.println("=== 🍔 WELCOME TO FOOD ORDERING SYSTEM 🍔 ===");

        while (true) {
            System.out.println("\n1. Login");
            System.out.println("2. Exit");
            System.out.print("Choose an option: ");
            String choice = scanner.nextLine();

            if (choice.equals("1")) {
                handleLogin(scanner);
            } else if (choice.equals("2")) {
                System.out.println("Goodbye!");
                break;
            }
        }
    }

    private static void handleLogin(Scanner scanner) {
        System.out.print("\nEnter Email: ");
        String email = scanner.nextLine();
        System.out.print("Enter Password: ");
        String password = scanner.nextLine();

        // Step 1: Get the User ID instead of just true/false
        int userId = UserDAO.login(email, password);

        if (userId != -1) {
            loggedInUserId = userId; // Save it!
            System.out.println("✅ LOGIN SUCCESSFUL! Welcome User #" + userId);
            showUserDashboard(scanner);
        } else {
            System.out.println("❌ Login Failed. Wrong email or password.");
        }
    }

    private static void showUserDashboard(Scanner scanner) {
        while (true) {
            System.out.println("\n--- 🏠 MAIN DASHBOARD ---");
            System.out.println("1. View Menu");
            System.out.println("2. Place Order"); // We are building this now!
            System.out.println("3. Logout");
            System.out.print("Choose an option: ");

            String choice = scanner.nextLine();

            if (choice.equals("1")) {
                MenuDAO.getAllMenuItems();
            } else if (choice.equals("2")) {
                handlePlaceOrder(scanner);
            } else if (choice.equals("3")) {
                loggedInUserId = -1; // Clear user on logout
                System.out.println("Logging out...");
                break;
            }
        }
    }

    // Step 3: New method to handle inputs
    private static void handlePlaceOrder(Scanner scanner) {
        System.out.println("\n--- 🛒 PLACE ORDER ---");

        // Show menu first so they know IDs
        MenuDAO.getAllMenuItems();

        System.out.print("Enter the ID of the food item: ");
        // Note: Using nextLine and parsing int is safer than nextInt() in loops
        int itemId = Integer.parseInt(scanner.nextLine());

        System.out.print("Enter Quantity: ");
        int quantity = Integer.parseInt(scanner.nextLine());

        System.out.println("Processing...");
        boolean success = OrderDAO.placeOrder(loggedInUserId, itemId, quantity);

        if (success) {
            System.out.println("✅ ORDER PLACED SUCCESSFULLY!");
        } else {
            System.out.println("❌ Failed to place order. Check Item ID.");
        }
    }
}