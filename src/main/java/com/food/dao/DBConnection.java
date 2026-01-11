package com.food.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // 1. UPDATE TO ORACLE URL
    // Format: jdbc:oracle:thin:@[HOST]:[PORT]:[SERVICE_NAME]
    // If 'xe' doesn't work, try 'orcl' or 'xepdb1'
    private static final String URL = "jdbc:oracle:thin:@localhost:1521:xe";

    // 2. UPDATE CREDENTIALS
    // These must match what you use in SQL Plus / SQL Developer
    private static final String USERNAME = "SYSTEM";
    private static final String PASSWORD = "Arepp";

    public static Connection getConnection() {
        Connection connection = null;
        try {
            // 3. LOAD ORACLE DRIVER (Not com.mysql.cj.jdbc.Driver)
            Class.forName("oracle.jdbc.OracleDriver");

            connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            // System.out.println("Connection successful!"); // Optional debug

        } catch (ClassNotFoundException e) {
            System.err.println("Oracle JDBC Driver not found! Check your pom.xml dependencies.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Connection Failed! Check URL, User, or Password.");
            e.printStackTrace();
        }
        return connection;
    }
}