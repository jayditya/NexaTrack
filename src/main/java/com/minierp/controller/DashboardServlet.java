package com.minierp.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.minierp.util.DBConnection;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int totalProducts = 0;
        int totalOrders = 0;
        int lowStockCount = 0;

        try (Connection conn = DBConnection.getConnection()) {
            Statement stmt = conn.createStatement();

            // Total Products
            ResultSet rs1 = stmt.executeQuery("SELECT COUNT(*) FROM products");
            if (rs1.next()) totalProducts = rs1.getInt(1);

            // Total Orders
            ResultSet rs2 = stmt.executeQuery("SELECT COUNT(*) FROM orders");
            if (rs2.next()) totalOrders = rs2.getInt(1);

            // Low Stock (Items < 5)
            ResultSet rs3 = stmt.executeQuery("SELECT COUNT(*) FROM products WHERE stock_quantity < 5");
            if (rs3.next()) lowStockCount = rs3.getInt(1);

            request.setAttribute("totalProducts", totalProducts);
            request.setAttribute("totalOrders", totalOrders);
            request.setAttribute("lowStock", lowStockCount);

            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp");
        }
    }
}