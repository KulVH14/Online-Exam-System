package com.prj301.dao;

import com.prj301.config.DBConfig;
import com.prj301.model.SchoolClass;
import com.prj301.model.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClassDAO {

    public List<SchoolClass> getAllClasses() {
        List<SchoolClass> list = new ArrayList<>();
        // JOIN với Users để lấy tên giáo viên phụ trách
        String sql = """
            SELECT c.*, u.full_name AS teacher_name 
            FROM Classes c 
            LEFT JOIN Users u ON c.teacher_id = u.user_id 
            ORDER BY c.class_id DESC
            """;
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                SchoolClass sc = new SchoolClass();
                sc.setClassId(rs.getInt("class_id"));
                sc.setClassName(rs.getString("class_name"));
                sc.setTeacherId(rs.getInt("teacher_id"));
                sc.setTeacherName(rs.getString("teacher_name"));
                list.add(sc);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public boolean createClass(String className, int teacherId) {
        String sql = "INSERT INTO Classes (class_name, teacher_id) VALUES (?, ?)";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, className);
            if (teacherId > 0) ps.setInt(2, teacherId);
            else ps.setNull(2, java.sql.Types.INTEGER);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateClass(int classId, String className, int teacherId) {
        String sql = "UPDATE Classes SET class_name = ?, teacher_id = ? WHERE class_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, className);
            if (teacherId > 0) ps.setInt(2, teacherId);
            else ps.setNull(2, java.sql.Types.INTEGER);
            ps.setInt(3, classId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteClass(int classId) {
        String sql = "DELETE FROM Classes WHERE class_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, classId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
    // Lấy danh sách học sinh chưa có trong lớp để hiển thị lên Dropdown
public List<User> getStudentsNotInClass(int classId) {
    List<User> list = new ArrayList<>();
    String sql = "SELECT * FROM Users WHERE role = 'Student' AND user_id NOT IN (SELECT student_id FROM Class_Students WHERE class_id = ?)";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, classId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(new User(rs.getInt("user_id"), rs.getString("username"), rs.getString("full_name"), "Student"));
        }
    } catch (Exception e) { e.printStackTrace(); }
    return list;
}

// Add học sinh vào lớp
public boolean addStudentToClass(int classId, int studentId) {
    String sql = "INSERT INTO Class_Students (class_id, student_id) VALUES (?, ?)";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, classId);
        ps.setInt(2, studentId);
        return ps.executeUpdate() > 0;
    } catch (Exception e) { e.printStackTrace(); }
    return false;
}

// Lấy danh sách học sinh ĐANG Ở TRONG lớp
public List<User> getStudentsInClass(int classId) {
    List<User> list = new ArrayList<>();
    String sql = """
        SELECT u.* 
        FROM Users u 
        JOIN Class_Students cs ON u.user_id = cs.student_id 
        WHERE cs.class_id = ?
        """;
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, classId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(new User(rs.getInt("user_id"), rs.getString("username"), rs.getString("full_name"), "Student"));
        }
    } catch (Exception e) { e.printStackTrace(); }
    return list;
}

// Xóa học sinh khỏi lớp
public boolean removeStudentFromClass(int classId, int studentId) {
    String sql = "DELETE FROM Class_Students WHERE class_id = ? AND student_id = ?";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, classId);
        ps.setInt(2, studentId);
        return ps.executeUpdate() > 0;
    } catch (Exception e) { e.printStackTrace(); }
    return false;
}

// Lấy danh sách lớp mà giáo viên này được đảm nhiệm
public List<SchoolClass> getClassesByTeacher(int teacherId) {
    List<SchoolClass> list = new ArrayList<>();
    String sql = "SELECT * FROM Classes WHERE teacher_id = ? ORDER BY class_name";
    try (Connection conn = DBConfig.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, teacherId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            SchoolClass sc = new SchoolClass();
            sc.setClassId(rs.getInt("class_id"));
            sc.setClassName(rs.getString("class_name"));
            sc.setTeacherId(rs.getInt("teacher_id"));
            list.add(sc);
        }
    } catch (Exception e) { e.printStackTrace(); }
    return list;
}
}