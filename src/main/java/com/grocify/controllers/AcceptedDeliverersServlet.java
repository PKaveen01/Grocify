package com.grocify.controllers;

import com.grocify.dao.DelivererDAO;
import com.grocify.models.Deliverer;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/acceptedDeliverers")
public class AcceptedDeliverersServlet extends HttpServlet {
    private DelivererDAO delivererDAO;

    @Override
    public void init() {
        delivererDAO = new DelivererDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Deliverer> acceptedDeliverers = delivererDAO.getDeliverersByStatus("accepted");
        request.setAttribute("acceptedDeliverers", acceptedDeliverers);
        request.getRequestDispatcher("ManageDeliverers.jsp").forward(request, response);
    }
}
