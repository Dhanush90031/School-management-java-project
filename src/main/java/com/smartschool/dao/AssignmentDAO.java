package com.smartschool.dao;

import com.smartschool.model.Assignment;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AssignmentDAO {

    public void addAssignment(Assignment assignment) {
        String sql = "INSERT INTO assignments (class_id, subject_id, title, description, deadline, posted_by) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, assignment.getClassId());
            pstmt.setInt(2, assignment.getSubjectId());
            pstmt.setString(3, assignment.getTitle());
            pstmt.setString(4, assignment.getDescription());
            pstmt.setDate(5, assignment.getDeadline());
            pstmt.setInt(6, assignment.getPostedBy());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Assignment> getAllAssignments() {
        List<Assignment> list = new ArrayList<>();
        String sql = "SELECT * FROM assignments";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Assignment a = new Assignment();
                a.setId(rs.getInt("id"));
                a.setClassId(rs.getInt("class_id"));
                a.setSubjectId(rs.getInt("subject_id"));
                a.setTitle(rs.getString("title"));
                a.setDescription(rs.getString("description"));
                a.setDeadline(rs.getDate("deadline"));
                list.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
