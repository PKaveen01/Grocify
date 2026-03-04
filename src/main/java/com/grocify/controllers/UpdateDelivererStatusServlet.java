package com.grocify.controllers;

import com.grocify.dao.DelivererDAO;
import com.grocify.models.Deliverer;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;


@WebServlet("/updateDelivererStatus")
public class UpdateDelivererStatusServlet extends HttpServlet {
    private DelivererDAO delivererDAO;

    public void init() {
        delivererDAO = new DelivererDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int delivererId = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action"); // "accept" or "decline"

        try {
            String status = action.equals("accept") ? "accepted" : "declined";
            delivererDAO.updateDelivererStatus(delivererId, status);
        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.sendRedirect("pendingDeliverers");
    }
}
