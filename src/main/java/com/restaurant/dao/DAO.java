package com.restaurant.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DAO {
    protected Connection con;

    public DAO() {
        String dbUrl = "jdbc:mysql://localhost:3306/restaurant_db?autoReconnect=true&useSSL=false&allowPublicKeyRetrieval=true";
        String dbUser = "root";
        String dbPass = "130104";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Cannot connect to the database", e);
        }
    }
}