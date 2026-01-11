package com.food.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private static Connection con;

    public static Connection getConnection() {
        try {
            if (con == null || con.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                // Ensure the DB name 'food_ordering_db' matches your phpMyAdmin
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/food_ordering_db", "root", "");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}