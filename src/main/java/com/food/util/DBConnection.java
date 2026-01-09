package com.food.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // ⚠️ IMPORTANT: You must change these 3 lines to match Arif's database later!
    // Ask Arif: "What did you name the database?" (e.g., food_ordering_db)
    private static final String URL = "jdbc:mysql://localhost:3306/food_ordering_db";
    private static final String USER = "root";       // Default XAMPP/MySQL username
    private static final String PASSWORD = "";       // Default is often empty

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            System.out.println("❌ Connection Failed! Check your database name.");
        }
        return con;
    }
}