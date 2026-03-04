package com.grocify.controllers;

import com.grocify.dao.DelivererDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/removeDeliverer")
public class RemoveDelivererServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idStr = request.getParameter("id");
            System.out.println("Received deliverer ID: " + idStr); // Debug line

            if (idStr == null || idStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Deliverer ID is missing or empty.");
            }

            int delivererId = Integer.parseInt(idStr);
            DelivererDAO dao = new DelivererDAO();
            boolean success = dao.removeDeliverer(delivererId);

            System.out.println("Deliverer removal success: " + success);

            response.sendRedirect("acceptedDeliverers");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
