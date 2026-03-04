package com.grocify.controllers;

import com.grocify.dao.UserDAO;
import com.grocify.models.User;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = userDAO.loginUser(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("Id", user.getId()); // ✅ Required for JSP check
            


            // DEBUG: Log to server console
            System.out.println("User logged in: " + user.getUsername());
            System.out.println("Session ID set: " + session.getAttribute("Id"));

            // Redirect based on user type
            String userType = user.getType();
            System.out.println("User type: " + userType);
            
            session.setAttribute("user_type", user.getType());

            if ("DM".equalsIgnoreCase(userType)) {
                response.sendRedirect("pendingDeliverers");
            } else {
                response.sendRedirect("index.jsp");
            }

        } else {
            System.out.println("Login failed for user: " + username);
            request.setAttribute("error", "Invalid username or password.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
            dispatcher.forward(request, response);
        }
    }

}
