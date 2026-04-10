package com.prj301.controller;

import com.prj301.dao.UserDAO;
import com.prj301.model.User;
import jakarta.servlet.http.HttpSession;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final UserDAO userDAO = new UserDAO();

    // Check bảo mật: Trả về Admin nếu đúng quyền, trả về null nếu là fake
    private User getAdmin(HttpSession session) {
        User u = (User) session.getAttribute("currentUser");
        return (u != null && "Admin".equals(u.getRole())) ? u : null;
    }

    // Giao diện Dashboard quản lý User
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (getAdmin(session) == null) return "redirect:/login";
        
        model.addAttribute("users", userDAO.getAllUsers());
        return "admin/dashboard";
    }

    // Admin thêm user mới (Cấp tài khoản cho Giáo viên/Học sinh)
    @PostMapping("/users/add")
    public String addUser(@ModelAttribute User user, HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        
        // Mặc định pass là 123456 cho Admin tạo, user tự đổi sau
        user.setPassword("123456"); 
        userDAO.register(user);
        return "redirect:/admin/dashboard";
    }

    // Admin đổi quyền/Cập nhật user
    @PostMapping("/users/edit")
    public String editUser(@ModelAttribute User user, HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        
        userDAO.updateUser(user);
        return "redirect:/admin/dashboard";
    }

    // Admin xóa user
    @GetMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable int id, HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        
        userDAO.deleteUser(id);
        return "redirect:/admin/dashboard";
    }
    // Admin reset mật khẩu về mặc định (123456)
    @GetMapping("/users/reset-password/{id}")
    public String resetPassword(@PathVariable int id, HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        
        userDAO.updatePassword(id, "123456");
        return "redirect:/admin/dashboard"; // Bạn có thể thêm flash attribute báo thành công nếu dùng Spring Boot, nhưng ở đây ta dùng redirect đơn giản
    }
    // ... code cũ của AdminController ...
    private final com.prj301.dao.ClassDAO classDAO = new com.prj301.dao.ClassDAO();

    // 1. Hiển thị trang Quản lý Lớp học
    @GetMapping("/classes")
    public String classManagement(HttpSession session, Model model) {
        if (getAdmin(session) == null) return "redirect:/login";
        
        model.addAttribute("classes", classDAO.getAllClasses());
        // Lấy danh sách Users nhưng chỉ lọc ra Giáo Viên để truyền vào dropdown
        java.util.List<User> allUsers = userDAO.getAllUsers();
        allUsers.removeIf(u -> !"Teacher".equals(u.getRole()));
        model.addAttribute("teachers", allUsers);
        // Lấy danh sách Học sinh để truyền vào dropdown của Modal thêm học sinh
List<User> students = userDAO.getAllUsers();
students.removeIf(u -> !"Student".equals(u.getRole()));
model.addAttribute("students", students);
        return "admin/classes";
    }

    // 2. Thêm Lớp học mới & Gắn Giáo viên
    @PostMapping("/classes/add")
    public String addClass(@RequestParam String className, 
                           @RequestParam(defaultValue = "0") int teacherId, 
                           HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        classDAO.createClass(className, teacherId);
        return "redirect:/admin/classes";
    }

    // 3. Chỉnh sửa Lớp / Đổi Giáo viên
    @PostMapping("/classes/edit")
    public String editClass(@RequestParam int classId, 
                            @RequestParam String className, 
                            @RequestParam(defaultValue = "0") int teacherId, 
                            HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        classDAO.updateClass(classId, className, teacherId);
        return "redirect:/admin/classes";
    }

    // 4. Xóa Lớp
    @GetMapping("/classes/delete/{id}")
    public String deleteClass(@PathVariable int id, HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        classDAO.deleteClass(id);
        return "redirect:/admin/classes";
    }

    @PostMapping("/classes/add-student")
    public String addStudentToClass(@RequestParam int classId, @RequestParam int studentId, HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        classDAO.addStudentToClass(classId, studentId);
        return "redirect:/admin/classes"; 
    }

    // Lấy danh sách học sinh của lớp dưới dạng JSON (cho Modal AJAX)
    @GetMapping("/classes/students-json/{id}")
    @ResponseBody
    public List<User> getStudentsJson(@PathVariable int id, HttpSession session) {
        if (getAdmin(session) == null) return null;
        return classDAO.getStudentsInClass(id);
    }

    // Xóa học sinh khỏi lớp
    @PostMapping("/classes/remove-student")
    public String removeStudent(@RequestParam int classId, @RequestParam int studentId, HttpSession session) {
        if (getAdmin(session) == null) return "redirect:/login";
        classDAO.removeStudentFromClass(classId, studentId);
        return "redirect:/admin/classes";
    }
}