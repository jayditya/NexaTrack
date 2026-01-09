package com.minierp.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // Database Config
	private static final String URL = "jdbc:mysql://localhost:3306/minierp_db";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "root"; // CHANGE THIS if your password is not 'root'

    public static Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connection;
    }
}