package com.grocify.dao;

import com.grocify.models.Deliverer;
import java.sql.*;
import java.util.List;
import java.util.ArrayList;

public class DelivererDAO {
    private Connection con;

    public DelivererDAO(Connection con) {
        this.con = con;
    }
    
    public DelivererDAO() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            this.con = DriverManager.getConnection("jdbc:mysql://localhost:3306/grocify", "root", "4686991");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public Deliverer getDelivererById(int id) {
        Deliverer deliverer = null;
        String query = "SELECT * FROM deliverer WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(query)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                deliverer = new Deliverer();
                deliverer.setId(rs.getInt("id"));
                deliverer.setFullName(rs.getString("full_name"));
                deliverer.setDateOfBirth(rs.getString("date_of_birth"));
                deliverer.setGender(rs.getString("gender"));
                deliverer.setNic(rs.getString("nic"));
                deliverer.setContactNumber(rs.getString("contact_number"));
                deliverer.setEmail(rs.getString("email"));
                deliverer.setAddress(rs.getString("address"));
                deliverer.setLicenseNumber(rs.getString("license_number"));
                deliverer.setLicenseExpiry(rs.getString("license_expiry"));
                deliverer.setLicenseCategory(rs.getString("license_category"));
                deliverer.setOwnsVehicle(rs.getBoolean("owns_vehicle"));
                deliverer.setVehicleType(rs.getString("vehicle_type"));
                deliverer.setVehicleRegistration(rs.getString("vehicle_registration"));
                deliverer.setHasExperience(rs.getBoolean("has_experience"));
                deliverer.setYearsExperience(rs.getInt("years_of_experience"));
                deliverer.setWorkingDays(rs.getString("working_days"));
                deliverer.setPreferredHours(rs.getString("preferred_hours"));
                deliverer.setWillingOnHolidays(rs.getBoolean("willing_on_holidays"));
                deliverer.setMedicalConditions(rs.getString("medical_conditions"));
                deliverer.setEmergencyContactName(rs.getString("emergency_contact_name"));
                deliverer.setEmergencyContactRelationship(rs.getString("emergency_contact_relationship"));
                deliverer.setEmergencyContactPhone(rs.getString("emergency_contact_phone"));
                deliverer.setUsername(rs.getString("username"));
                deliverer.setPassword(rs.getString("password"));  // if needed
                deliverer.setActiveStatus(rs.getString("active_status"));
                deliverer.setDeliveryCount(rs.getInt("delivery_count"));
            }
            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return deliverer;
    }




    public boolean isUsernameUsed(String username) throws SQLException {
        String query = "SELECT username FROM deliverer WHERE username = ?";
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, username);
        ResultSet rs = pst.executeQuery();
        boolean exists = rs.next();
        rs.close();
        pst.close();
        return exists;
    }

    public boolean saveDeliverer(Deliverer d) throws SQLException {
        String query = "INSERT INTO deliverer (full_name, date_of_birth, gender, nic, contact_number, email, address," +
                " license_number, license_expiry, license_category, owns_vehicle, vehicle_type, vehicle_registration," +
                " has_experience, years_of_experience, working_days, preferred_hours, willing_on_holidays," +
                " medical_conditions, emergency_contact_name, emergency_contact_relationship, emergency_contact_phone," +
                " username, password, active_status, delivery_count) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, d.getFullName());
        pst.setString(2, d.getDateOfBirth());
        pst.setString(3, d.getGender());
        pst.setString(4, d.getNic());
        pst.setString(5, d.getContactNumber());
        pst.setString(6, d.getEmail());
        pst.setString(7, d.getAddress());
        pst.setString(8, d.getLicenseNumber());
        pst.setString(9, d.getLicenseExpiry());
        pst.setString(10, d.getLicenseCategory());
        pst.setBoolean(11, d.isOwnsVehicle());
        pst.setString(12, d.getVehicleType());
        pst.setString(13, d.getVehicleRegistration());
        pst.setBoolean(14, d.isHasExperience());
        pst.setInt(15, d.getYearsExperience());
        pst.setString(16, d.getWorkingDays());
        pst.setString(17, d.getPreferredHours());
        pst.setBoolean(18, d.isWillingOnHolidays());
        pst.setString(19, d.getMedicalConditions());
        pst.setString(20, d.getEmergencyContactName());
        pst.setString(21, d.getEmergencyContactRelationship());
        pst.setString(22, d.getEmergencyContactPhone());
        pst.setString(23, d.getUsername());
        pst.setString(24, d.getPassword());
        pst.setString(25, d.getActiveStatus()); // default "pending"
        pst.setInt(26, d.getDeliveryCount()); // default 0

        int rows = pst.executeUpdate();
        pst.close();
        return rows > 0;
    }

    // New method for login verification
    public Deliverer getDelivererByUsernameAndPassword(String username, String password) {
        Deliverer d = null;
        String query = "SELECT * FROM deliverer WHERE username = ? AND password = ?";
        try (PreparedStatement pst = con.prepareStatement(query)) {
            pst.setString(1, username);
            pst.setString(2, password);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                
                d = new Deliverer(
                		
                	
                    rs.getString("full_name"),
                    rs.getString("date_of_birth"),
                    rs.getString("gender"),
                    rs.getString("nic"),
                    rs.getString("contact_number"),
                    rs.getString("email"),
                    rs.getString("address"),
                    rs.getString("license_number"),
                    rs.getString("license_expiry"),
                    rs.getString("license_category"),
                    rs.getBoolean("owns_vehicle"),
                    rs.getString("vehicle_type"),
                    rs.getString("vehicle_registration"),
                    rs.getBoolean("has_experience"),
                    rs.getInt("years_of_experience"),
                    rs.getString("working_days"),
                    rs.getString("preferred_hours"),
                    rs.getBoolean("willing_on_holidays"),
                    rs.getString("medical_conditions"),
                    rs.getString("emergency_contact_name"),
                    rs.getString("emergency_contact_relationship"),
                    rs.getString("emergency_contact_phone"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("active_status"),
                    rs.getInt("delivery_count")
                    
                    
                );
                d.setId(rs.getInt("id"));
            
            }
            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return d;
    }
    
 // 1. Get all deliverers where active_status = 'pending'
    public List<Deliverer> getPendingDeliverers() throws SQLException {
        List<Deliverer> deliverers = new ArrayList<>();

        String query = "SELECT * FROM deliverer WHERE active_status = 'pending'";
        PreparedStatement pst = con.prepareStatement(query);
        ResultSet rs = pst.executeQuery();

        while (rs.next()) {
            Deliverer d = new Deliverer();
            d.setId(rs.getInt("id"));
            d.setFullName(rs.getString("full_name"));
            d.setDateOfBirth(rs.getString("date_of_birth"));
            d.setGender(rs.getString("gender"));
            d.setNic(rs.getString("nic"));
            d.setContactNumber(rs.getString("contact_number"));
            d.setEmail(rs.getString("email"));
            d.setAddress(rs.getString("address"));
            d.setLicenseNumber(rs.getString("license_number"));
            d.setLicenseExpiry(rs.getString("license_expiry"));
            d.setLicenseCategory(rs.getString("license_category"));
            d.setOwnsVehicle(rs.getBoolean("owns_vehicle"));
            d.setVehicleType(rs.getString("vehicle_type"));
            d.setVehicleRegistration(rs.getString("vehicle_registration"));
            d.setHasExperience(rs.getBoolean("has_experience"));
            d.setYearsExperience(rs.getInt("years_of_experience"));
            d.setWorkingDays(rs.getString("working_days"));
            d.setPreferredHours(rs.getString("preferred_hours"));
            d.setWillingOnHolidays(rs.getBoolean("willing_on_holidays"));
            d.setMedicalConditions(rs.getString("medical_conditions"));
            d.setEmergencyContactName(rs.getString("emergency_contact_name"));
            d.setEmergencyContactRelationship(rs.getString("emergency_contact_relationship"));
            d.setEmergencyContactPhone(rs.getString("emergency_contact_phone"));
            d.setUsername(rs.getString("username"));
            d.setPassword(rs.getString("password")); // Only if needed for internal use
            d.setActiveStatus(rs.getString("active_status")); // Should be "pending"
            // NOTE: Do NOT include delivery_count or suspension_status
            deliverers.add(d);
        }

        rs.close();
        pst.close();
        return deliverers;
    }
    
    private Deliverer mapResultSetToDeliverer(ResultSet rs) throws SQLException {
        Deliverer d = new Deliverer();
        d.setId(rs.getInt("id"));
        d.setFullName(rs.getString("full_name"));
        d.setDateOfBirth(rs.getString("date_of_birth"));
        d.setGender(rs.getString("gender"));
        d.setNic(rs.getString("nic"));
        d.setContactNumber(rs.getString("contact_number"));
        d.setEmail(rs.getString("email"));
        d.setAddress(rs.getString("address"));
        d.setLicenseNumber(rs.getString("license_number"));
        d.setLicenseExpiry(rs.getString("license_expiry"));
        d.setLicenseCategory(rs.getString("license_category"));
        d.setOwnsVehicle(rs.getBoolean("owns_vehicle"));
        d.setVehicleType(rs.getString("vehicle_type"));
        d.setVehicleRegistration(rs.getString("vehicle_registration"));
        d.setHasExperience(rs.getBoolean("has_experience"));
        d.setYearsExperience(rs.getInt("years_of_experience"));
        d.setWorkingDays(rs.getString("working_days"));
        d.setPreferredHours(rs.getString("preferred_hours"));
        d.setWillingOnHolidays(rs.getBoolean("willing_on_holidays"));
        d.setMedicalConditions(rs.getString("medical_conditions"));
        d.setEmergencyContactName(rs.getString("emergency_contact_name"));
        d.setEmergencyContactRelationship(rs.getString("emergency_contact_relationship"));
        d.setEmergencyContactPhone(rs.getString("emergency_contact_phone"));
        d.setUsername(rs.getString("username"));
        d.setPassword(rs.getString("password"));
        d.setActiveStatus(rs.getString("active_status"));
        d.setDeliveryCount(rs.getInt("delivery_count"));
        d.setSuspensionStatus(rs.getString("suspension_status")); // add if used in frontend
        return d;
    }


    // 2. Update deliverer's active status
    public void updateDelivererStatus(int delivererId, String status) throws SQLException {
        String query = "UPDATE deliverer SET active_status = ? WHERE id = ?";
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, status); // should be "accepted" or "declined"
        pst.setInt(2, delivererId);
        pst.executeUpdate();
        pst.close();
    }
    
    
    public List<Deliverer> getDeliverersByStatus(String status) {
        List<Deliverer> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM deliverer WHERE active_status = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, status);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Deliverer d = mapResultSetToDeliverer(rs);
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateSuspensionStatus(int id, String newStatus) {
        boolean updated = false;
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "UPDATE deliverer SET suspension_status = ? WHERE id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, newStatus);
            stmt.setInt(2, id);
            updated = stmt.executeUpdate() > 0; // checks if any row was affected
        } catch (Exception e) {
            e.printStackTrace();
        }
        return updated;
    }


    public boolean removeDeliverer(int id) {
        String query = "DELETE FROM deliverer WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id);
            int affectedRows = stmt.executeUpdate();
            return affectedRows > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }



    
    
    


}
