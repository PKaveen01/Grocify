package com.grocify.controllers;

import com.grocify.dao.DelivererDAO;
import com.grocify.models.Deliverer;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/viewDeliverer")
public class ViewDelivererServlet extends HttpServlet {
    private DelivererDAO delivererDAO;

    public void init() {
        delivererDAO = new DelivererDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            Deliverer deliverer = delivererDAO.getDelivererById(id);
            request.setAttribute("deliverer", deliverer);
            RequestDispatcher dispatcher = request.getRequestDispatcher("DelivererDetails.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
