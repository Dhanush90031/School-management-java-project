package com.smartschool.dao;

import com.smartschool.model.Exam;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExamDAO {

    public void addExam(Exam exam) {
        String sql = "INSERT INTO exams (exam_name, start_date, end_date, class_id) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, exam.getExamName());
            pstmt.setDate(2, exam.getStartDate());
            pstmt.setDate(3, exam.getEndDate());
            pstmt.setInt(4, exam.getClassId());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Exam> getAllExams() {
        List<Exam> exams = new ArrayList<>();
        String sql = "SELECT * FROM exams";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Exam e = new Exam();
                e.setId(rs.getInt("id"));
                e.setExamName(rs.getString("exam_name"));
                e.setStartDate(rs.getDate("start_date"));
                e.setEndDate(rs.getDate("end_date"));
                e.setClassId(rs.getInt("class_id"));
                exams.add(e);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return exams;
    }
}
