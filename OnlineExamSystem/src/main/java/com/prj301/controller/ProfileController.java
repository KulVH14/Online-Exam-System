package com.prj301.controller;

import com.prj301.dao.UserDAO;
import com.prj301.model.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/profile")
public class ProfileController {

    private final UserDAO userDAO = new UserDAO();

    @GetMapping("/change-password")
    public String showChangePasswordPage(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/login";
        
        // Không cho phép tài khoản Google đổi mật khẩu cục bộ
        if ("GOOGLE_AUTH".equals(user.getPassword())) {
            return getRedirectUrl(user.getRole());
        }
        return "change-password"; 
    }

    @PostMapping("/change-password")
    public String doChangePassword(@RequestParam String oldPassword,
                                   @RequestParam String newPassword,
                                   @RequestParam String confirmPassword,
                                   HttpSession session, Model model) {
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null) return "redirect:/login";

        // Kiểm tra xác nhận mật khẩu
        if (!newPassword.equals(confirmPassword)) {
            model.addAttribute("error", "Mật khẩu xác nhận không khớp!");
            return "change-password";
        }

        // Kiểm tra mật khẩu cũ có đúng không
        User checkUser = userDAO.login(currentUser.getUsername(), oldPassword);
        if (checkUser != null) {
            userDAO.updatePassword(currentUser.getUserId(), newPassword);
            currentUser.setPassword(newPassword); // Cập nhật luôn session
            session.setAttribute("currentUser", currentUser);
            model.addAttribute("success", "Đổi mật khẩu thành công!");
            return "change-password";
        } else {
            model.addAttribute("error", "Mật khẩu cũ không chính xác!");
            return "change-password";
        }
    }

    // Tiện ích điều hướng về đúng Dashboard theo Role
    private String getRedirectUrl(String role) {
        if ("Admin".equals(role)) return "redirect:/admin/dashboard";
        if ("Teacher".equals(role)) return "redirect:/teacher/exams";
        return "redirect:/student/dashboard";
    }
}