package com.grocify.controllers;

import com.grocify.dao.OrderDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;



@WebServlet("/orderAction")
public class OrderActionServlet extends HttpServlet {



    private final OrderDAO orderDAO = new OrderDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String orderIdStr = request.getParameter("orderId");
        int orderId;

        try {
            orderId = Integer.parseInt(orderIdStr);
        } catch (NumberFormatException e) {
            System.out.println("Invalid orderId: " + orderIdStr);
            response.sendRedirect("DelivererDashboard.jsp?status=invalid_order");
            return;
        }
        
        orderDAO.printOrderStatus(orderId);


        System.out.println("Action: " + action);
        System.out.println("Order ID Raw: " + orderIdStr);

        HttpSession session = request.getSession();
        Integer delivererId = (Integer) session.getAttribute("delivererId");

        System.out.println("Deliverer ID from session: " + delivererId);

        if (delivererId == null) {
            response.sendRedirect("driverLogin.jsp");
            return;
        }

        boolean success = false;

        switch (action) {
            case "pickup":
                success = orderDAO.pickUpOrder(orderId, delivererId);
                break;
            case "cancel":
                success = orderDAO.cancelOrderPickup(orderId);
                break;
            case "deliver":
                success = orderDAO.markOrderAsDelivered(orderId, delivererId);
                break;
        }

        System.out.println("Action success: " + success);

        if (success) {
            response.sendRedirect("PickedUpOrders.jsp?status=success");
        } else {
            response.sendRedirect("PickedUpOrders.jsp?status=failure");
        }
    }


}
