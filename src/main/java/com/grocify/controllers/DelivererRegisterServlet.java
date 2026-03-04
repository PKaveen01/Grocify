package com.grocify.controllers;

import com.grocify.dao.DelivererDAO;
import com.grocify.models.Deliverer;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;

public class DelivererRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Fetch form parameters
        String fullName = request.getParameter("fullName");
        String dateOfBirth = request.getParameter("dateOfBirth");
        String gender = request.getParameter("gender");
        String nic = request.getParameter("nic");
        String contactNumber = request.getParameter("contactNumber");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String licenseNumber = request.getParameter("licenseNumber");
        String licenseExpiry = request.getParameter("licenseExpiry");
        String licenseCategory = request.getParameter("licenseCategory");
        boolean ownsVehicle = "true".equals(request.getParameter("ownsVehicle"));
        String vehicleType = request.getParameter("vehicleType");
        String vehicleRegistration = request.getParameter("vehicleRegistration");
        boolean hasExperience = "true".equals(request.getParameter("hasExperience"));
        int yearsExperience = 0;
        try {
            yearsExperience = Integer.parseInt(request.getParameter("yearsExperience"));
        } catch (NumberFormatException e) {
            // default 0
        }

        // For working days, multiple checkbox values, collect all
        String[] workingDaysArr = request.getParameterValues("workingDays");
        String workingDays = "";
        if (workingDaysArr != null) {
            workingDays = String.join(",", workingDaysArr);
        }

        String preferredHours = request.getParameter("preferredHours");
        boolean willingOnHolidays = "true".equals(request.getParameter("willingOnHolidays"));
        String medicalConditions = request.getParameter("medicalConditions");
        String emergencyContactName = request.getParameter("emergencyContactName");
        String emergencyContactRelationship = request.getParameter("emergencyContactRelationship");
        String emergencyContactPhone = request.getParameter("emergencyContactPhone");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Basic server-side validations:
        if (username == null || username.trim().isEmpty() || password == null || confirmPassword == null || !password.equals(confirmPassword)) {
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('Invalid username or passwords do not match!');window.history.back();</script>");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/grocify", "root", "4686991");

            DelivererDAO dao = new DelivererDAO(con);

            if (dao.isUsernameUsed(username)) {
                response.setContentType("text/html");
                response.getWriter().println("<script>alert('Username already in use, please choose another!');window.history.back();</script>");
                return;
            }

            Deliverer d = new Deliverer(fullName, dateOfBirth, gender, nic, contactNumber, email, address, licenseNumber,
                    licenseExpiry, licenseCategory, ownsVehicle, vehicleType, vehicleRegistration, hasExperience,
                    yearsExperience, workingDays, preferredHours, willingOnHolidays, medicalConditions,
                    emergencyContactName, emergencyContactRelationship, emergencyContactPhone, username, password);

            boolean success = dao.saveDeliverer(d);

            if (success) {
                response.setContentType("text/html");
                response.getWriter().println("<script>alert('Your registration request is pending. Please wait for acceptance.'); window.location='index.jsp';</script>");
            } else {
                response.setContentType("text/html");
                response.getWriter().println("<script>alert('Something went wrong. Please try again.'); window.history.back();</script>");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('Server error: " + e.getMessage() + "'); window.history.back();</script>");
        }
    }
}
