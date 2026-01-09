package com.food.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // This method connects to the database you just created
    public static Connection getConnection() {
        Connection con = null;
        try {
            // 1. Load the MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 2. Connect to 'food_db' with user 'root' and no password
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/food_db", "root", "");

        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }

    // TEST AREA: Run this file to check if it works!
    public static void main(String[] args) {
        Connection con = getConnection();
        if (con != null) {
            System.out.println("✅ SUCCESS! Database Connected Successfully.");
        } else {
            System.out.println("❌ ERROR: Could not connect.");
        }
    }
}

