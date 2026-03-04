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

@WebServlet("/pendingDeliverers")
public class PendingDeliverersServlet extends HttpServlet {
    private DelivererDAO delivererDAO;

    public void init() {
        delivererDAO = new DelivererDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Deliverer> pendingList = delivererDAO.getPendingDeliverers();
            request.setAttribute("pendingDeliverers", pendingList);
            RequestDispatcher dispatcher = request.getRequestDispatcher("DMDashboard.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
