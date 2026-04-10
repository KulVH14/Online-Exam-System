package com.prj301.model;

import java.sql.Timestamp;

public class Result {
    private int resultId;
    private int examId;
    private int studentId;
    private double score;
    private int totalQ;
    private Timestamp submittedAt;
    private boolean isCheating;
    private String studentName;   // join từ Users
    private String examName;      // join từ Exams
    private String aiReview;      // Lưu trữ nhận xét từ AI Gemini

    public Result() {}

    public int getResultId() { return resultId; }
    public void setResultId(int resultId) { this.resultId = resultId; }

    public int getExamId() { return examId; }
    public void setExamId(int examId) { this.examId = examId; }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }

    public double getScore() { return score; }
    public void setScore(double score) { this.score = score; }

    public int getTotalQ() { return totalQ; }
    public void setTotalQ(int totalQ) { this.totalQ = totalQ; }

    public Timestamp getSubmittedAt() { return submittedAt; }
    public void setSubmittedAt(Timestamp submittedAt) { this.submittedAt = submittedAt; }

    public boolean isCheating() { return isCheating; }
    public void setCheating(boolean cheating) { isCheating = cheating; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getExamName() { return examName; }
    public void setExamName(String examName) { this.examName = examName; }

    // Thêm Get/Set cho AI Review
    public String getAiReview() { return aiReview; }
    public void setAiReview(String aiReview) { this.aiReview = aiReview; }
}