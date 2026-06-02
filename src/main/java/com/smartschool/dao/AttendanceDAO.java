package com.smartschool.dao;

import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

public class AttendanceDAO {

    public void markAttendance(int studentId, Date date, String status, int takenBy) {
        String sql = "INSERT INTO attendance (student_id, date, status, taken_by) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, studentId);
            pstmt.setDate(2, date);
            pstmt.setString(3, status);
            pstmt.setInt(4, takenBy);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public Map<String, Integer> getAttendanceStats() {
        Map<String, Integer> stats = new HashMap<>();
        // Example stats: Count present/absent
        String sql = "SELECT status, COUNT(*) as count FROM attendance GROUP BY status";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                stats.put(rs.getString("status"), rs.getInt("count"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }
}
