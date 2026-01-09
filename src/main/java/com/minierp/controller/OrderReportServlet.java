package com.minierp.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.minierp.model.Order;
import com.minierp.util.DBConnection;

@WebServlet("/orders") 
public class OrderReportServlet extends HttpServlet {

    // 1. THIS HANDLES THE "SELL" FORM SUBMISSION (POST)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String productId = request.getParameter("productId");
        String customer = request.getParameter("customerName");
        String quantity = request.getParameter("quantity");

        try (Connection conn = DBConnection.getConnection()) {
            // Start a transaction to ensure both steps succeed or fail together
            conn.setAutoCommit(false);

            // Step A: Insert the record into the 'orders' table
            String sqlOrder = "INSERT INTO orders (product_id, customer_name, quantity) VALUES (?, ?, ?)";
            PreparedStatement ps1 = conn.prepareStatement(sqlOrder);
            ps1.setInt(1, Integer.parseInt(productId));
            ps1.setString(2, customer);
            ps1.setInt(3, Integer.parseInt(quantity));
            ps1.executeUpdate();

            // Step B: Deduct the sold quantity from the 'products' table
            String sqlUpdate = "UPDATE products SET stock_quantity = stock_quantity - ? WHERE product_id = ?";
            PreparedStatement ps2 = conn.prepareStatement(sqlUpdate);
            ps2.setInt(1, Integer.parseInt(quantity));
            ps2.setInt(2, Integer.parseInt(productId));
            ps2.executeUpdate();

            conn.commit(); // Save changes permanently
            response.sendRedirect("orders"); // Redirect to history page
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("inventory?error=transaction_failed");
        }
    }

    // 2. THIS HANDLES VIEWING THE HISTORY (GET)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Order> orderList = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            // SQL JOIN to get product names for the history table
            String sql = "SELECT o.order_id, p.name, o.customer_name, o.quantity, o.order_date " +
                         "FROM orders o JOIN products p ON o.product_id = p.product_id ORDER BY o.order_id DESC";
            ResultSet rs = conn.createStatement().executeQuery(sql);

            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setProductName(rs.getString("name"));
                o.setCustomerName(rs.getString("customer_name"));
                o.setQuantity(rs.getInt("quantity"));
                o.setOrderDate(rs.getString("order_date"));
                orderList.add(o);
            }
            request.setAttribute("orderList", orderList);
            request.getRequestDispatcher("orders.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}