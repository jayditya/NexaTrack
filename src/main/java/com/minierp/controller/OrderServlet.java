package com.minierp.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.minierp.util.DBConnection;

@WebServlet("/placeOrder")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        String customerName = request.getParameter("customerName");
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            if (conn == null) {
                response.sendRedirect("inventory?msg=Error");
                return;
            }

            // Start Transaction
            conn.setAutoCommit(false); 

            // 1. Insert into Orders table
            String orderSql = "INSERT INTO orders (product_id, customer_name, quantity) VALUES (?, ?, ?)";
            PreparedStatement orderStmt = conn.prepareStatement(orderSql);
            orderStmt.setInt(1, productId);
            orderStmt.setString(2, customerName);
            orderStmt.setInt(3, quantity);
            orderStmt.executeUpdate();

            // 2. Reduce Stock in Products table
            String stockSql = "UPDATE products SET stock_quantity = stock_quantity - ? WHERE product_id = ?";
            PreparedStatement stockStmt = conn.prepareStatement(stockSql);
            stockStmt.setInt(1, quantity);
            stockStmt.setInt(2, productId);
            stockStmt.executeUpdate();

            // Commit transaction
            conn.commit(); 
            response.sendRedirect("inventory?msg=OrderPlaced");

        } catch (Exception e) {
            e.printStackTrace();
            if (conn != null) {
                try { conn.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            }
            response.sendRedirect("inventory?msg=Error");
        }
    }
}