package com.prj301.model;

public class SchoolClass {
    private int classId;
    private String className;
    private int teacherId;
    private String teacherName; // Tên giáo viên (để hiển thị lên UI)

    public SchoolClass() {}

    public int getClassId() { return classId; }
    public void setClassId(int classId) { this.classId = classId; }

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    public int getTeacherId() { return teacherId; }
    public void setTeacherId(int teacherId) { this.teacherId = teacherId; }

    public String getTeacherName() { return teacherName; }
    public void setTeacherName(String teacherName) { this.teacherName = teacherName; }
}