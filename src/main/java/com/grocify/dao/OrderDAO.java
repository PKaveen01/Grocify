package com.grocify.dao;

import java.sql.*;
import java.util.*;
import com.grocify.models.Order;
import com.grocify.dao.DBUtil;

public class OrderDAO {

    // Get all pending orders
    public List<Order> getPendingOrders() {
        List<Order> orders = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM orders WHERE delivery_status = 'Pending' AND deliverer_id IS NULL";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Order order = new Order(
                    rs.getInt("order_id"),
                    rs.getInt("user_id"),
                    rs.getTimestamp("order_date"),
                    rs.getDouble("total_amount"),
                    rs.getString("delivery_address"),
                    rs.getString("delivery_status"),
                    rs.getInt("deliverer_id")
                );
                orders.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }
    
    public void printOrderStatus(int orderId) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT deliverer_id, delivery_status FROM orders WHERE order_id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, orderId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                System.out.println("Order " + orderId + ": deliverer_id = " + rs.getObject("deliverer_id") + ", delivery_status = " + rs.getString("delivery_status"));
            } else {
                System.out.println("Order not found with ID: " + orderId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }


    // Assign deliverer and update status to Picked_Up
    public boolean pickUpOrder(int orderId, int delivererId) {
        try (Connection conn = DBUtil.getConnection()) {
            String checkSql = "SELECT deliverer_id, delivery_status FROM orders WHERE order_id = ?";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setInt(1, orderId);
            ResultSet rs = checkStmt.executeQuery();
            if (rs.next()) {
                System.out.println("Before pick up: deliverer_id=" + rs.getObject("deliverer_id") + ", delivery_status=" + rs.getString("delivery_status"));
            } else {
                System.out.println("Order not found with id: " + orderId);
                return false;
            }

            String sql = "UPDATE orders SET deliverer_id = ?, delivery_status = 'Picked_Up' " +
                         "WHERE order_id = ? AND deliverer_id IS NULL AND delivery_status = 'Pending'";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, delivererId);
            stmt.setInt(2, orderId);
            int rowsUpdated = stmt.executeUpdate();
            System.out.println("Rows updated: " + rowsUpdated);
            return rowsUpdated > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }



    // Get picked-up orders for a specific deliverer
    public List<Order> getPickedUpOrdersByDeliverer(int delivererId) {
        List<Order> orders = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM orders WHERE deliverer_id = ? AND delivery_status = 'Picked_Up'";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, delivererId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Order order = new Order(
                    rs.getInt("order_id"),
                    rs.getInt("user_id"),
                    rs.getTimestamp("order_date"),
                    rs.getDouble("total_amount"),
                    rs.getString("delivery_address"),
                    rs.getString("delivery_status"),
                    rs.getInt("deliverer_id")
                );
                orders.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }

    // Cancel pickup: set deliverer_id to NULL and status back to Pending
    public boolean cancelOrderPickup(int orderId) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "UPDATE orders SET deliverer_id = NULL, delivery_status = 'Pending' WHERE order_id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, orderId);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Deliver order: update status and increment deliverer’s delivery_count
    public boolean markOrderAsDelivered(int orderId, int delivererId) {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            String sql1 = "UPDATE orders SET delivery_status = 'Delivered' WHERE order_id = ?";
            PreparedStatement stmt1 = conn.prepareStatement(sql1);
            stmt1.setInt(1, orderId);
            stmt1.executeUpdate();

            String sql2 = "UPDATE deliverer SET delivery_count = delivery_count + 1 WHERE id = ?";
            PreparedStatement stmt2 = conn.prepareStatement(sql2);
            stmt2.setInt(1, delivererId);
            stmt2.executeUpdate();

            conn.commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException se) {
                se.printStackTrace();
            }
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (SQLException se) {
                se.printStackTrace();
            }
        }
        return false;
    }
}
