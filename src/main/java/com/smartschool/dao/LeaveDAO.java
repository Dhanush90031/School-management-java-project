package com.smartschool.dao;

import com.smartschool.model.LeaveApplication;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LeaveDAO {

    public void addApplication(LeaveApplication app) {
        String sql = "INSERT INTO leave_applications (applicant_id, role, reason, start_date, end_date) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, app.getApplicantId());
            pstmt.setString(2, app.getRole());
            pstmt.setString(3, app.getReason());
            pstmt.setDate(4, app.getStartDate());
            pstmt.setDate(5, app.getEndDate());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<LeaveApplication> getAllApplications() {
        List<LeaveApplication> list = new ArrayList<>();
        String sql = "SELECT * FROM leave_applications";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                LeaveApplication la = new LeaveApplication();
                la.setId(rs.getInt("id"));
                la.setApplicantId(rs.getInt("applicant_id"));
                la.setRole(rs.getString("role"));
                la.setReason(rs.getString("reason"));
                la.setStartDate(rs.getDate("start_date"));
                la.setEndDate(rs.getDate("end_date"));
                la.setStatus(rs.getString("status"));
                list.add(la);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
