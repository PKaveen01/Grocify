package com.grocify.controllers;

import com.grocify.dao.DelivererDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/updateSuspensionStatus")
public class UpdateSuspensionStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int delivererId = Integer.parseInt(request.getParameter("delivererId"));
            String newStatus = request.getParameter("newStatus");

            DelivererDAO dao = new DelivererDAO();
            boolean updated = dao.updateSuspensionStatus(delivererId, newStatus);

            System.out.println("Suspension status updated: " + updated); // debugging log

            // Optionally add logging
            System.out.println("Updated suspension status: " + updated);


            // Redirect to ManageDeliverers.jsp (you can also forward if you're using a controller)
            response.sendRedirect("acceptedDeliverers");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp"); // Optional error page
        }
    }
}
