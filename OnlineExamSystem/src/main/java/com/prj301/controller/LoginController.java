package com.prj301.controller;

import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdTokenVerifier;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.gson.GsonFactory;
import com.prj301.dao.UserDAO;
import com.prj301.model.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;

@Controller
public class LoginController {

    private final UserDAO userDAO = new UserDAO();
    // Thay ID này bằng Client ID của bạn trên Google Cloud Console
    private static final String CLIENT_ID = "896993601593-hmn89qo1oj3slrmi10s4cqkj0q7tmi14.apps.googleusercontent.com"; 

    @GetMapping("/")
    public String home() {
        return "redirect:/login";
    }

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // Xử lý Login truyền thống
    @PostMapping("/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          HttpSession session, Model model) {
        User user = userDAO.login(username, password);
        return handleUserRedirect(user, session, model);
    }

    // Xử lý Login bằng Google OAuth2
    @PostMapping("/oauth2/google")
    public String googleLogin(@RequestParam("credential") String credential, 
                              HttpSession session, Model model) {
        try {
            GoogleIdTokenVerifier verifier = new GoogleIdTokenVerifier.Builder(new NetHttpTransport(), new GsonFactory())
                    .setAudience(Collections.singletonList(CLIENT_ID))
                    .build();

            GoogleIdToken idToken = verifier.verify(credential);
            if (idToken != null) {
                GoogleIdToken.Payload payload = idToken.getPayload();
                String email = payload.getEmail();
                String name = (String) payload.get("name");

                // Kiểm tra xem User đã tồn tại chưa
                User user = userDAO.findByEmail(email);
                if (user == null) {
                    // Tự động đăng ký nếu là tài khoản mới
                    user = userDAO.registerGoogleUser(email, name);
                }
                return handleUserRedirect(user, session, model);
            } else {
                model.addAttribute("error", "Xác thực Google thất bại (Token không hợp lệ).");
            }
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Lỗi hệ thống khi đăng nhập bằng Google.");
        }
        return "login";
    }

    // Hàm tiện ích để phân luồng 3 Role
    private String handleUserRedirect(User user, HttpSession session, Model model) {
        if (user != null) {
            session.setAttribute("currentUser", user);
            switch (user.getRole()) {
                case "Admin": return "redirect:/admin/dashboard"; // Bạn cần tạo AdminController sau này
                case "Teacher": return "redirect:/teacher/exams";
                default: return "redirect:/student/dashboard";
            }
        }
        model.addAttribute("error", "Sai tài khoản hoặc mật khẩu!");
        return "login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    @GetMapping("/teacher/dashboard")
    public String teacherDashboard() {
        return "redirect:/teacher/exams"; 
    }
}