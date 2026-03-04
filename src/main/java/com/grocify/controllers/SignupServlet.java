package com.grocify.controllers;

import com.grocify.dao.UserDAO;
import com.grocify.models.User;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class SignupServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        

        if (!password.equals(confirmPassword)) {
            response.getWriter().println("<script>alert('Passwords do not match!'); window.history.back();</script>");
            return;
        }

        User user = new User(fullName, username, email, password);
        UserDAO dao = new UserDAO();

        try {
            if (dao.isUsernameTaken(username)) {
                response.getWriter().println("<script>alert('Username is already taken. Please use another.'); window.history.back();</script>");
            } else {
                dao.registerUser(user);
                response.sendRedirect("index.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
