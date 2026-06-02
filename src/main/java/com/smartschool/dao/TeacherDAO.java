package com.smartschool.dao;

import com.smartschool.model.Teacher;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TeacherDAO {

    public void addTeacher(Teacher teacher) {
        String sql = "INSERT INTO teachers (user_id, name, email, subject_specialty, contact, qualification, join_date) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, teacher.getUserId());
            pstmt.setString(2, teacher.getName());
            pstmt.setString(3, teacher.getEmail());
            pstmt.setString(4, teacher.getSubjectSpecialty());
            pstmt.setString(5, teacher.getContact());
            pstmt.setString(6, teacher.getQualification());
            pstmt.setDate(7, teacher.getJoinDate());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Teacher> getAllTeachers() {
        List<Teacher> teachers = new ArrayList<>();
        String sql = "SELECT * FROM teachers";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Teacher t = new Teacher();
                t.setId(rs.getInt("id"));
                t.setUserId(rs.getInt("user_id"));
                t.setName(rs.getString("name"));
                t.setEmail(rs.getString("email"));
                t.setSubjectSpecialty(rs.getString("subject_specialty"));
                t.setContact(rs.getString("contact"));
                t.setQualification(rs.getString("qualification"));
                teachers.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return teachers;
    }
}
