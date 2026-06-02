package com.smartschool.dao;

import com.smartschool.model.Timetable;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TimetableDAO {

    public void addTimetable(Timetable timetable) {
        String sql = "INSERT INTO timetables (class_id, day_of_week, start_time, end_time, subject_id) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, timetable.getClassId());
            pstmt.setString(2, timetable.getDayOfWeek());
            pstmt.setTime(3, timetable.getStartTime());
            pstmt.setTime(4, timetable.getEndTime());
            pstmt.setInt(5, timetable.getSubjectId());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Timetable> getAllTimetables() {
        List<Timetable> list = new ArrayList<>();
        String sql = "SELECT * FROM timetables";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Timetable t = new Timetable();
                t.setId(rs.getInt("id"));
                t.setClassId(rs.getInt("class_id"));
                t.setDayOfWeek(rs.getString("day_of_week"));
                t.setStartTime(rs.getTime("start_time"));
                t.setEndTime(rs.getTime("end_time"));
                t.setSubjectId(rs.getInt("subject_id"));
                list.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
