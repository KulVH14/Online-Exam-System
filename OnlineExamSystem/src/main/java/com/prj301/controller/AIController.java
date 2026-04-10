package com.prj301.controller;

import com.prj301.dao.QuestionDAO;
import com.prj301.model.Question;
import com.prj301.model.User;
import com.prj301.service.GeminiService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/teacher/ai")
public class AIController {

    private final GeminiService geminiService = new GeminiService();
    private final QuestionDAO questionDAO = new QuestionDAO();

    @GetMapping("")
    public String aiPage() {
        return "teacher/ai-generate";
    }

    @PostMapping("/generate")
    public String generateQuestions(@RequestParam String prompt,
                                    HttpSession session,
                                    Model model) {
        List<Question> generated = geminiService.generateQuestions(prompt);
        session.setAttribute("generatedQuestions", generated);
        model.addAttribute("questions", generated);
        model.addAttribute("prompt", prompt);
        return "teacher/ai-preview";
    }

    // Sửa lại hàm saveSelected
@PostMapping("/save-selected")
public String saveSelected(@RequestParam(value = "selectedIndexes", required = false) int[] selectedIndexes,
                           HttpSession session) {
    User teacher = (User) session.getAttribute("currentUser");
    @SuppressWarnings("unchecked")
    List<Question> generated = (List<Question>) session.getAttribute("generatedQuestions");

    // Thêm check null ở đây
    if (selectedIndexes != null && generated != null) {
        for (int idx : selectedIndexes) {
            Question q = generated.get(idx);
            q.setTeacherId(teacher.getUserId());
            questionDAO.insert(q);
        }
    }
    return "redirect:/teacher/questions";
}
}
