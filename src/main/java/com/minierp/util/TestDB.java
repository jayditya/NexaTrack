package com.minierp.util;

import java.sql.Connection;

public class TestDB {
    public static void main(String[] args) {
        System.out.println("--- Testing Database Connection ---");
        
        Connection conn = DBConnection.getConnection();
        
        if (conn != null) {
            System.out.println("✅ SUCCESS! Database Connected Successfully.");
        } else {
            System.out.println("❌ FAILURE! Connection is NULL.");
            System.out.println("👉 CHECK ECLIPSE CONSOLE ABOVE FOR RED ERROR TEXT!");
        }
    }
}