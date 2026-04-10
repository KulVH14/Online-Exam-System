package com.prj301.model;

import java.util.List;

public class Exam {
    private int examId;
    private String examName;
    private int classId;
    private int teacherId;
    private int durationMin;
    private boolean isActive;
    private boolean allowMultiple; // Thêm cờ cho phép thi nhiều lần
    private List<Question> questions;

    public Exam() {}

    public int getExamId() { return examId; }
    public void setExamId(int examId) { this.examId = examId; }

    public String getExamName() { return examName; }
    public void setExamName(String examName) { this.examName = examName; }

    public int getClassId() { return classId; }
    public void setClassId(int classId) { this.classId = classId; }

    public int getTeacherId() { return teacherId; }
    public void setTeacherId(int teacherId) { this.teacherId = teacherId; }

    public int getDurationMin() { return durationMin; }
    public void setDurationMin(int durationMin) { this.durationMin = durationMin; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    
    public boolean isAllowMultiple() { return allowMultiple; }
    public void setAllowMultiple(boolean allowMultiple) { this.allowMultiple = allowMultiple; }

    public List<Question> getQuestions() { return questions; }
    public void setQuestions(List<Question> questions) { this.questions = questions; }
    private boolean allowReview; 

    public boolean isAllowReview() { return allowReview; }
    public void setAllowReview(boolean allowReview) { this.allowReview = allowReview; }
    private boolean publishScore;
    public boolean isPublishScore() { return publishScore; }
    public void setPublishScore(boolean publishScore) { this.publishScore = publishScore; }
}