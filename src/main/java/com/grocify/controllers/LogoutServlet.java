package com.grocify.controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false); // Get current session, don't create if it doesn't exist
        if (session != null) {
            session.invalidate(); // Invalidate session
        }

        response.sendRedirect("login.jsp"); // Redirect to login page
    }
}
