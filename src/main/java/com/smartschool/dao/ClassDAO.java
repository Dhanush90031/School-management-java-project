package com.smartschool.dao;

import com.smartschool.model.SchoolClass;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClassDAO {

    public List<SchoolClass> getClassesByTeacher(int teacherId) {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM classes WHERE teacher_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, teacherId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    SchoolClass c = new SchoolClass();
                    c.setId(rs.getInt("id"));
                    c.setClassName(rs.getString("class_name"));
                    c.setSection(rs.getString("section"));
                    c.setTeacherId(rs.getInt("teacher_id"));
                    classes.add(c);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return classes;
    }

    public List<SchoolClass> getAllClasses() {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM classes";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                SchoolClass c = new SchoolClass();
                c.setId(rs.getInt("id"));
                c.setClassName(rs.getString("class_name"));
                c.setSection(rs.getString("section"));
                c.setTeacherId(rs.getInt("teacher_id"));
                classes.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return classes;
    }

    public void addClass(SchoolClass schoolClass) {
        String sql = "INSERT INTO classes (class_name, section, teacher_id) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, schoolClass.getClassName());
            pstmt.setString(2, schoolClass.getSection());
            pstmt.setInt(3, schoolClass.getTeacherId());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
