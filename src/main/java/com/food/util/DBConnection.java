package com.food.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    // We use 127.0.0.1 to avoid "localhost" confusion
    private static final String URL = "jdbc:mysql://127.0.0.1:3306/food_ordering_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "";

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}