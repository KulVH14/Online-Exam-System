package com.prj301.controller;

import com.prj301.dao.ExamDAO;
import com.prj301.dao.ResultDAO;
import com.prj301.model.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/student")
public class StudentController {

    private final ExamDAO examDAO = new ExamDAO();
    private final ResultDAO resultDAO = new ResultDAO();

    private User getStudent(HttpSession session) {
        User u = (User) session.getAttribute("currentUser");
        return (u != null && u.getRole().equals("Student")) ? u : null;
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User student = getStudent(session);
        if (student == null) return "redirect:/login";
        
        model.addAttribute("exams", examDAO.getExamsByStudentId(student.getUserId()));
        return "student/dashboard";
    }

    @GetMapping("/take-exam/{examId}")
    public String takeExam(@PathVariable int examId,
                           HttpSession session, Model model) {
        User student = getStudent(session);
        if (student == null) return "redirect:/login";

        Exam exam = examDAO.getExamWithQuestions(examId);
        
        if (!exam.isAllowMultiple() && resultDAO.hasStudentTaken(examId, student.getUserId())) {
            model.addAttribute("message", "Bài thi này chỉ được làm 1 lần và bạn đã hoàn thành!");
            return "student/already-submitted";
        }

        // TÍNH NĂNG MỚI: Trộn thứ tự câu hỏi
        if (exam.getQuestions() != null) {
            java.util.Collections.shuffle(exam.getQuestions());
        }

        model.addAttribute("exam", exam);
        return "student/take-exam";
    }

    @PostMapping("/submit-exam")
public String submitExam(@RequestParam int examId,
                         @RequestParam Map<String, String> allParams,
                         @RequestParam(defaultValue = "false") boolean isCheating,
                         HttpSession session, Model model) {
    User student = getStudent(session);
    if (student == null) return "redirect:/login";

    Exam exam = examDAO.getExamWithQuestions(examId);
    List<Question> questions = exam.getQuestions();

    int correct = 0;
    double score = 0.0;
    
    // Map lưu trữ đáp án học sinh chọn: Key là questionId, Value là 'A','B','C','D'
    Map<Integer, String> studentAnswers = new java.util.HashMap<>();

    if (isCheating) {
        score = 0.0;
        correct = 0;
        model.addAttribute("cheatMessage", "🚨 Bài thi của bạn đã bị ghi nhận 0 điểm do vi phạm quy chế!");
    } else {
        for (Question q : questions) {
            String ans = allParams.get("ans_" + q.getQuestionId());
            if (ans == null) ans = ""; // Xử lý trường hợp bỏ trống
            studentAnswers.put(q.getQuestionId(), ans);
            
            if (q.getCorrectAns().equals(ans)) correct++;
        }
        score = questions.isEmpty() ? 0 : (double) correct / questions.size() * 10;
        score = Math.round(score * 10.0) / 10.0;
    }

    Result result = new Result();
    result.setExamId(examId);
    result.setStudentId(student.getUserId());
    result.setScore(score);
    result.setTotalQ(questions.size());
    result.setCheating(isCheating);
    
    // Lưu Result và lấy ID
    int resultId = resultDAO.saveResultAndGetId(result);

    // Lưu chi tiết đáp án
    if (resultId > 0 && !isCheating) {
        resultDAO.saveResultDetails(resultId, studentAnswers);
    }

    model.addAttribute("resultId", resultId); // Gửi ID qua trang kết quả
    model.addAttribute("score", score);
    model.addAttribute("correct", correct);
    model.addAttribute("total", questions.size());
    model.addAttribute("exam", exam);
    
    return "student/result";
}
@GetMapping("/review-exam/{resultId}")
public String reviewExam(@PathVariable int resultId, HttpSession session, Model model) {
    User student = getStudent(session);
    if (student == null) return "redirect:/login";

    Result result = resultDAO.getResultById(resultId);
    if (result == null || result.getStudentId() != student.getUserId()) {
        return "redirect:/student/dashboard";
    }

    Exam exam = examDAO.getExamWithQuestions(result.getExamId());
    if (!exam.isAllowReview()) {
        return "redirect:/student/dashboard";
    }

    // Lấy map chứa câu trả lời của học sinh từ Database
    Map<Integer, String> studentAnswers = resultDAO.getStudentAnswers(resultId);

    model.addAttribute("exam", exam);
    model.addAttribute("studentAnswers", studentAnswers); // Ném qua View
    model.addAttribute("resultScore", result.getScore());
    
    return "student/review-exam";
}
}