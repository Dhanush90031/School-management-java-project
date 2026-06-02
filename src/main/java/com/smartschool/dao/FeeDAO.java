package com.smartschool.dao;

import com.smartschool.model.Fee;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FeeDAO {

    public void addFee(Fee fee) {
        String sql = "INSERT INTO fees (student_id, amount, status, due_date) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, fee.getStudentId());
            pstmt.setDouble(2, fee.getAmount());
            pstmt.setString(3, fee.getStatus());
            pstmt.setDate(4, fee.getDueDate());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Fee> getAllFees() {
        List<Fee> fees = new ArrayList<>();
        String sql = "SELECT * FROM fees"; // Join with Student table for names in real app
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Fee f = new Fee();
                f.setId(rs.getInt("id"));
                f.setStudentId(rs.getInt("student_id"));
                f.setAmount(rs.getDouble("amount"));
                f.setStatus(rs.getString("status"));
                f.setDueDate(rs.getDate("due_date"));
                fees.add(f);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return fees;
    }
}
