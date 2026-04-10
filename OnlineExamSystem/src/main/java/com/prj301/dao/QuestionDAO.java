package com.prj301.dao;

import com.prj301.config.DBConfig;
import com.prj301.model.Question;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuestionDAO {

    public List<Question> getByTeacher(int teacherId) {
        List<Question> list = new ArrayList<>();
        String sql = "SELECT * FROM Questions WHERE teacher_id = ? ORDER BY created_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, teacherId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapQuestion(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public List<Question> getByCategory(String category) {
        List<Question> list = new ArrayList<>();
        String sql = "SELECT * FROM Questions WHERE category = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, category);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapQuestion(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Question getById(int id) {
        String sql = "SELECT * FROM Questions WHERE question_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapQuestion(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Question q) {
        String sql = """
            INSERT INTO Questions
              (teacher_id,category,content,option_a,option_b,option_c,option_d,
               correct_ans,explanation,difficulty,image_url)
            VALUES (?,?,?,?,?,?,?,?,?,?,?)
            """;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, q.getTeacherId());
            ps.setString(2, q.getCategory());
            ps.setString(3, q.getContent());
            ps.setString(4, q.getOptionA());
            ps.setString(5, q.getOptionB());
            ps.setString(6, q.getOptionC());
            ps.setString(7, q.getOptionD());
            ps.setString(8, q.getCorrectAns());
            ps.setString(9, q.getExplanation());
            ps.setString(10, q.getDifficulty());
            ps.setString(11, q.getImageUrl());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean update(Question q) {
        String sql = """
            UPDATE Questions SET category=?,content=?,option_a=?,option_b=?,
            option_c=?,option_d=?,correct_ans=?,explanation=?,difficulty=?,image_url=?
            WHERE question_id=?
            """;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, q.getCategory());
            ps.setString(2, q.getContent());
            ps.setString(3, q.getOptionA());
            ps.setString(4, q.getOptionB());
            ps.setString(5, q.getOptionC());
            ps.setString(6, q.getOptionD());
            ps.setString(7, q.getCorrectAns());
            ps.setString(8, q.getExplanation());
            ps.setString(9, q.getDifficulty());
            ps.setString(10, q.getImageUrl());
            ps.setInt(11, q.getQuestionId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(int questionId) {
        String sql = "DELETE FROM Questions WHERE question_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, questionId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    private Question mapQuestion(ResultSet rs) throws SQLException {
        Question q = new Question();
        q.setQuestionId(rs.getInt("question_id"));
        q.setTeacherId(rs.getInt("teacher_id"));
        q.setCategory(rs.getString("category"));
        q.setContent(rs.getString("content"));
        q.setOptionA(rs.getString("option_a"));
        q.setOptionB(rs.getString("option_b"));
        q.setOptionC(rs.getString("option_c"));
        q.setOptionD(rs.getString("option_d"));
        q.setCorrectAns(rs.getString("correct_ans"));
        q.setExplanation(rs.getString("explanation"));
        q.setDifficulty(rs.getString("difficulty"));
        q.setImageUrl(rs.getString("image_url"));
        return q;
    }
    // Thêm hàm này vào QuestionDAO.java
    public int insertAndGetId(Question q) {
        String sql = """
            INSERT INTO Questions
              (teacher_id,category,content,option_a,option_b,option_c,option_d,
               correct_ans,explanation,difficulty,image_url)
            VALUES (?,?,?,?,?,?,?,?,?,?,?)
            """;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setInt(1, q.getTeacherId());
            ps.setString(2, q.getCategory());
            ps.setString(3, q.getContent());
            ps.setString(4, q.getOptionA());
            ps.setString(5, q.getOptionB());
            ps.setString(6, q.getOptionC());
            ps.setString(7, q.getOptionD());
            ps.setString(8, q.getCorrectAns());
            ps.setString(9, q.getExplanation());
            ps.setString(10, q.getDifficulty());
            ps.setString(11, q.getImageUrl());
            
            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1); // Trả về question_id vừa được IDENTITY sinh ra
                    }
                }
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return -1; // Lỗi thì trả về -1
    }
    public List<String> getCategoriesByTeacher(int teacherId) {
    List<String> list = new ArrayList<>();
    String sql = "SELECT DISTINCT category FROM Questions WHERE teacher_id = ? AND category IS NOT NULL";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, teacherId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) list.add(rs.getString(1));
    } catch (Exception e) { e.printStackTrace(); }
    return list;
}

// Bổ sung hàm lấy câu hỏi theo giáo viên VÀ chủ đề
public List<Question> getByTeacherAndCategory(int teacherId, String category) {
    List<Question> list = new ArrayList<>();
    String sql = "SELECT * FROM Questions WHERE teacher_id = ? AND category = ? ORDER BY created_at DESC";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, teacherId);
        ps.setString(2, category);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) list.add(mapQuestion(rs));
    } catch (Exception e) { e.printStackTrace(); }
    return list;
}
}
