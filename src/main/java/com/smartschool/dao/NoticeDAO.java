package com.smartschool.dao;

import com.smartschool.model.Notice;
import com.smartschool.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NoticeDAO {

    public void addNotice(Notice notice) {
        String sql = "INSERT INTO notices (title, message, posted_by, target_audience) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, notice.getTitle());
            pstmt.setString(2, notice.getMessage());
            pstmt.setInt(3, notice.getPostedBy());
            pstmt.setString(4, notice.getTargetAudience());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Notice> getAllNotices() {
        List<Notice> notices = new ArrayList<>();
        String sql = "SELECT * FROM notices ORDER BY posted_date DESC";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Notice n = new Notice();
                n.setId(rs.getInt("id"));
                n.setTitle(rs.getString("title"));
                n.setMessage(rs.getString("message"));
                n.setPostedDate(rs.getTimestamp("posted_date"));
                n.setTargetAudience(rs.getString("target_audience"));
                notices.add(n);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return notices;
    }
}
