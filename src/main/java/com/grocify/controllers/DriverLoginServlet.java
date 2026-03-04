package com.grocify.controllers;

import com.grocify.dao.DelivererDAO;
import com.grocify.models.Deliverer;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;

public class DriverLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('Please enter username and password'); window.location='driverLogin.jsp';</script>");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/grocify", "root", "4686991");

            DelivererDAO dao = new DelivererDAO(con);
            Deliverer deliverer = dao.getDelivererByUsernameAndPassword(username, password);

            if (deliverer == null) {
                response.setContentType("text/html");
                response.getWriter().println("<script>alert('Invalid username or password'); window.location='driverLogin.jsp';</script>");
            } else {
                String status = deliverer.getActiveStatus();

                // DEBUG: Log deliverer info
                System.out.println("Deliverer found: ID=" + deliverer.getId() + ", Username=" + deliverer.getUsername() + ", Status=" + status);

                if ("accepted".equalsIgnoreCase(status)) {
                    HttpSession session = request.getSession();
                    session.setAttribute("loggedInDriver", deliverer);
                    session.setAttribute("delivererId", deliverer.getId()); 

                    // DEBUG: Log session attribute
                    System.out.println("Session attribute 'delivererId' set to: " + session.getAttribute("delivererId"));

                    response.sendRedirect("DelivererDashboard.jsp");
                } else if ("pending".equalsIgnoreCase(status)) {
                    response.setContentType("text/html");
                    response.getWriter().println("<script>alert('Your registration request is pending. Please wait for acceptance.'); window.location='driverLogin.jsp';</script>");
                } else if ("declined".equalsIgnoreCase(status)) {
                    response.setContentType("text/html");
                    response.getWriter().println("<script>alert('Sorry, your registration request has been declined.'); window.location='driverLogin.jsp';</script>");
                } else {
                    response.setContentType("text/html");
                    response.getWriter().println("<script>alert('Unknown account status. Please contact support.'); window.location='driverLogin.jsp';</script>");
                }
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('Server error: " + e.getMessage().replace("'", "\\'") + "'); window.location='driverLogin.jsp';</script>");
        }
    }
}
