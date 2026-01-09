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

@WebServlet("/register") 
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String name = request.getParameter("full_name");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO users (username, password, full_name) VALUES (?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, user);
            pstmt.setString(2, pass);
            pstmt.setString(3, name);
            
            pstmt.executeUpdate();
            response.sendRedirect("login.jsp?msg=RegSuccess");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?msg=Error");
        }
    }
}