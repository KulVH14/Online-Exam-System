package com.prj301.dao;

import com.prj301.config.DBConfig;
import com.prj301.model.Result;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ResultDAO {

    // 1. Cập nhật hàm lưu Result để trả về ID
public int saveResultAndGetId(Result r) {
    String sql = "INSERT INTO Results (exam_id,student_id,score,total_q,is_cheating) OUTPUT INSERTED.result_id VALUES (?,?,?,?,?)";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, r.getExamId());
        ps.setInt(2, r.getStudentId());
        ps.setDouble(3, r.getScore());
        ps.setInt(4, r.getTotalQ());
        ps.setBoolean(5, r.isCheating());
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt(1); // Trả về result_id
        }
    } catch (Exception e) { e.printStackTrace(); }
    return -1;
}

// 2. Thêm hàm lưu chi tiết bài làm
public void saveResultDetails(int resultId, java.util.Map<Integer, String> studentAnswers) {
    String sql = "INSERT INTO Result_Details (result_id, question_id, selected_ans) VALUES (?, ?, ?)";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        for (java.util.Map.Entry<Integer, String> entry : studentAnswers.entrySet()) {
            ps.setInt(1, resultId);
            ps.setInt(2, entry.getKey());
            ps.setString(3, entry.getValue());
            ps.addBatch(); // Dùng batch insert cho nhanh nếu đề có 50-100 câu
        }
        ps.executeBatch();
    } catch (Exception e) { e.printStackTrace(); }
}

// 3. Thêm hàm lấy lại bài làm của học sinh
public java.util.Map<Integer, String> getStudentAnswers(int resultId) {
    java.util.Map<Integer, String> answers = new java.util.HashMap<>();
    String sql = "SELECT question_id, selected_ans FROM Result_Details WHERE result_id = ?";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, resultId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            answers.put(rs.getInt("question_id"), rs.getString("selected_ans"));
        }
    } catch (Exception e) { e.printStackTrace(); }
    return answers;
}

    public List<Result> getResultsByExam(int examId) {
        List<Result> list = new ArrayList<>();
        String sql = """
            SELECT r.*, u.full_name AS student_name, e.exam_name
            FROM Results r
            JOIN Users u ON r.student_id = u.user_id
            JOIN Exams e ON r.exam_id = e.exam_id
            WHERE r.exam_id = ?
            ORDER BY r.submitted_at DESC
            """;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, examId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Result res = new Result();
                res.setResultId(rs.getInt("result_id"));
                res.setExamId(rs.getInt("exam_id"));
                res.setStudentId(rs.getInt("student_id"));
                res.setScore(rs.getDouble("score"));
                res.setTotalQ(rs.getInt("total_q"));
                res.setSubmittedAt(rs.getTimestamp("submitted_at"));
                res.setCheating(rs.getBoolean("is_cheating"));
                res.setStudentName(rs.getString("student_name"));
                res.setExamName(rs.getString("exam_name"));
                res.setAiReview(rs.getString("ai_review"));
                list.add(res);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Result getResultById(int resultId) {
        String sql = """
            SELECT r.*, u.full_name AS student_name, e.exam_name
            FROM Results r
            JOIN Users u ON r.student_id = u.user_id
            JOIN Exams e ON r.exam_id = e.exam_id
            WHERE r.result_id = ?
            """;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, resultId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Result res = new Result();
                res.setResultId(rs.getInt("result_id"));
                res.setExamId(rs.getInt("exam_id"));
                res.setStudentId(rs.getInt("student_id"));
                res.setScore(rs.getDouble("score"));
                res.setTotalQ(rs.getInt("total_q"));
                res.setSubmittedAt(rs.getTimestamp("submitted_at"));
                res.setCheating(rs.getBoolean("is_cheating"));
                res.setStudentName(rs.getString("student_name"));
                res.setExamName(rs.getString("exam_name"));
                res.setAiReview(rs.getString("ai_review"));
                return res;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean updateAiReview(int resultId, String aiReview) {
        String sql = "UPDATE Results SET ai_review = ? WHERE result_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, aiReview);
            ps.setInt(2, resultId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean hasStudentTaken(int examId, int studentId) {
        String sql = "SELECT COUNT(*) FROM Results WHERE exam_id=? AND student_id=?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, examId);
            ps.setInt(2, studentId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
    public boolean deleteResult(int resultId) {
        String sql = "DELETE FROM Results WHERE result_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, resultId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}