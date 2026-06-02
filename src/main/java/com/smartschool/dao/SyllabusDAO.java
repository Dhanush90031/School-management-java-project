package com.smartschool.dao;

import com.smartschool.model.Syllabus;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SyllabusDAO {

    public void addSyllabus(Syllabus syllabus) {
        String sql = "INSERT INTO syllabus (class_id, subject_id, topic, description, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, syllabus.getClassId());
            pstmt.setInt(2, syllabus.getSubjectId());
            pstmt.setString(3, syllabus.getTopic());
            pstmt.setString(4, syllabus.getDescription());
            pstmt.setString(5, syllabus.getStatus());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Syllabus> getAllSyllabus() {
        List<Syllabus> list = new ArrayList<>();
        String sql = "SELECT * FROM syllabus";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Syllabus s = new Syllabus();
                s.setId(rs.getInt("id"));
                s.setClassId(rs.getInt("class_id"));
                s.setSubjectId(rs.getInt("subject_id"));
                s.setTopic(rs.getString("topic"));
                s.setDescription(rs.getString("description"));
                s.setStatus(rs.getString("status"));
                list.add(s);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
