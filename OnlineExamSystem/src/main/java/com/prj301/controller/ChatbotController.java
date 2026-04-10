package com.prj301.controller;

import com.prj301.service.GeminiService;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/student/ai-chat")
public class ChatbotController {

    private final GeminiService geminiService = new GeminiService();

    @PostMapping(value = "/ask", produces = "text/plain;charset=UTF-8")
    @ResponseBody // Trả về text thuần cho AJAX xử lý, không render View
    public String askAI(@RequestParam String question) {
        if (question == null || question.trim().isEmpty()) {
            return "Bạn hãy nhập câu hỏi nhé!";
        }
        return geminiService.explainToStudent(question);
    }
}