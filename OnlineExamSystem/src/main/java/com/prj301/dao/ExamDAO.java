package com.prj301.dao;

import com.prj301.config.DBConfig;
import com.prj301.model.Exam;
import com.prj301.model.Question;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExamDAO {

    public List<Exam> getByTeacher(int teacherId) {
        List<Exam> list = new ArrayList<>();
        String sql = "SELECT * FROM Exams WHERE teacher_id = ? ORDER BY created_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, teacherId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapExam(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public List<Exam> getActiveByClass(int classId) {
        List<Exam> list = new ArrayList<>();
        String sql = "SELECT * FROM Exams WHERE class_id=? AND is_active=1";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, classId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapExam(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public int createExam(Exam exam) {
    // Sửa câu SQL, thêm 2 cột mới
    String sql = "INSERT INTO Exams (exam_name,class_id,teacher_id,duration_min,is_active,allow_multiple,publish_score,allow_review) " +
                 "OUTPUT INSERTED.exam_id VALUES (?,?,?,?,1,?,?,?)";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, exam.getExamName());
        ps.setInt(2, exam.getClassId());
        ps.setInt(3, exam.getTeacherId());
        ps.setInt(4, exam.getDurationMin());
        ps.setBoolean(5, exam.isAllowMultiple());
        
        // Thêm 2 tham số mới
        ps.setBoolean(6, exam.isPublishScore());
        ps.setBoolean(7, exam.isAllowReview());
        
        ResultSet rs = ps.executeQuery();
        if (rs.next()) return rs.getInt(1);
    } catch (Exception e) { e.printStackTrace(); }
    return -1;
}

    public boolean addQuestionToExam(int examId, int questionId, int order) {
        String sql = "INSERT INTO Exam_Questions (exam_id, question_id, order_num) VALUES (?,?,?)";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, examId);
            ps.setInt(2, questionId);
            ps.setInt(3, order);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public Exam getExamWithQuestions(int examId) {
        Exam exam = null;
        String sql = "SELECT * FROM Exams WHERE exam_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, examId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                exam = mapExam(rs);
                exam.setQuestions(getQuestionsOfExam(examId, conn));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return exam;
    }

    private List<Question> getQuestionsOfExam(int examId, Connection conn) throws SQLException {
        List<Question> list = new ArrayList<>();
        String sql = """
            SELECT q.* FROM Questions q
            JOIN Exam_Questions eq ON q.question_id = eq.question_id
            WHERE eq.exam_id = ?
            ORDER BY eq.order_num
            """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, examId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Question q = new Question();
            q.setQuestionId(rs.getInt("question_id"));
            q.setContent(rs.getString("content"));
            q.setOptionA(rs.getString("option_a"));
            q.setOptionB(rs.getString("option_b"));
            q.setOptionC(rs.getString("option_c"));
            q.setOptionD(rs.getString("option_d"));
            q.setCorrectAns(rs.getString("correct_ans"));
            q.setCategory(rs.getString("category"));
            q.setImageUrl(rs.getString("image_url"));
            list.add(q);
        }
        return list;
    }

    private Exam mapExam(ResultSet rs) throws SQLException {
    Exam e = new Exam();
    e.setExamId(rs.getInt("exam_id"));
    e.setExamName(rs.getString("exam_name"));
    e.setClassId(rs.getInt("class_id"));
    e.setTeacherId(rs.getInt("teacher_id"));
    e.setDurationMin(rs.getInt("duration_min"));
    e.setActive(rs.getBoolean("is_active"));
    e.setAllowMultiple(rs.getBoolean("allow_multiple"));
    
    // THÊM 2 DÒNG NÀY ĐỂ ĐỌC DATA TỪ SQL LÊN JAVA
    e.setPublishScore(rs.getBoolean("publish_score")); 
    e.setAllowReview(rs.getBoolean("allow_review"));   
    return e;
}

    public List<Exam> getExamsByStudentId(int studentId) {
        List<Exam> list = new ArrayList<>();
        String sql = "SELECT e.* FROM Exams e " +
                     "JOIN Class_Students cs ON e.class_id = cs.class_id " +
                     "WHERE cs.student_id = ? AND e.is_active = 1";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapExam(rs));
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return list;
    }

    public boolean updateExam(Exam exam, int[] questionIds) {
        try (Connection conn = DBConfig.getConnection()) {
            conn.setAutoCommit(false); // Bắt đầu transaction
            try {
                // 1. Cập nhật thông tin chung đề thi
                String sql = "UPDATE Exams SET exam_name=?, class_id=?, duration_min=?, is_active=?, allow_multiple=?, publish_score=?, allow_review=? WHERE exam_id=?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, exam.getExamName());
                    ps.setInt(2, exam.getClassId());
                    ps.setInt(3, exam.getDurationMin());
                    ps.setBoolean(4, exam.isActive());
                    ps.setBoolean(5, exam.isAllowMultiple());
                    ps.setBoolean(6, exam.isPublishScore());
                    ps.setBoolean(7, exam.isAllowReview());
                    ps.setInt(8, exam.getExamId());
                    ps.executeUpdate();
                }

                // 2. Xóa các câu hỏi cũ của đề thi này
                try (PreparedStatement psDel = conn.prepareStatement("DELETE FROM Exam_Questions WHERE exam_id=?")) {
                    psDel.setInt(1, exam.getExamId());
                    psDel.executeUpdate();
                }

                // 3. Thêm các câu hỏi mới bắt đầu từ 1
                if (questionIds != null && questionIds.length > 0) {
                    String sqlInsert = "INSERT INTO Exam_Questions (exam_id, question_id, order_num) VALUES (?, ?, ?)";
                    try (PreparedStatement psIns = conn.prepareStatement(sqlInsert)) {
                        for (int i = 0; i < questionIds.length; i++) {
                            psIns.setInt(1, exam.getExamId());
                            psIns.setInt(2, questionIds[i]);
                            psIns.setInt(3, i + 1);
                            psIns.addBatch();
                        }
                        psIns.executeBatch();
                    }
                }

                conn.commit();
                return true;
            } catch (Exception e) {
                conn.rollback();
                e.printStackTrace();
                throw new RuntimeException("Lỗi Transaction: " + e.getMessage(), e);
            } finally {
                try { conn.setAutoCommit(true); } catch (Exception ex) {}
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Lỗi UpdateExam DB: " + e.getMessage(), e);
        }
    }
    public boolean deleteExam(int examId) {
        try (Connection conn = DBConfig.getConnection()) {
            conn.setAutoCommit(false); // Bắt đầu transaction
            try {
                // 1. Xóa kết quả thi
                try(PreparedStatement ps1 = conn.prepareStatement("DELETE FROM Results WHERE exam_id=?")) {
                    ps1.setInt(1, examId); ps1.executeUpdate();
                }
                // 2. Xóa liên kết câu hỏi
                try(PreparedStatement ps2 = conn.prepareStatement("DELETE FROM Exam_Questions WHERE exam_id=?")) {
                    ps2.setInt(1, examId); ps2.executeUpdate();
                }
                // 3. Xóa đề thi
                try(PreparedStatement ps3 = conn.prepareStatement("DELETE FROM Exams WHERE exam_id=?")) {
                    ps3.setInt(1, examId); ps3.executeUpdate();
                }
                conn.commit();
                return true;
            } catch (Exception e) {
                conn.rollback();
                e.printStackTrace();
            } finally {
                conn.setAutoCommit(true);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}