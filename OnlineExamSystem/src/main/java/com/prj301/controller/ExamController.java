package com.prj301.controller;

import com.prj301.dao.ExamDAO;
import com.prj301.dao.QuestionDAO;
import com.prj301.dao.ResultDAO;
import com.prj301.model.Exam;
import com.prj301.model.Result;
import com.prj301.model.User;
import com.prj301.service.GeminiService;
import com.prj301.service.PdfExportService;

import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpServletResponse;

import java.io.File;
import java.nio.file.Files;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/teacher/exams")
public class ExamController {

    private final ExamDAO examDAO = new ExamDAO();
    private final QuestionDAO questionDAO = new QuestionDAO();
    private final ResultDAO resultDAO = new ResultDAO();
    private final GeminiService geminiService = new GeminiService();

    private User getTeacher(HttpSession session) {
        User u = (User) session.getAttribute("currentUser");
        return (u != null && "Teacher".equals(u.getRole())) ? u : null;
    }

    @GetMapping("")
    public String list(HttpSession session, Model model) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";
            model.addAttribute("exams", examDAO.getByTeacher(teacher.getUserId()));
            return "teacher/exam-list";
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi tải danh sách đề thi: " + e.getMessage());
            return "teacher/exam-list";
        }
    }

    @GetMapping("/create")
    public String createForm(HttpSession session, Model model) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";
            
            model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
            return "teacher/exam-create";
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi tải câu hỏi: " + e.getMessage());
            return "teacher/exam-create";
        }
    }

    @PostMapping("/create")
    public String doCreate(@RequestParam String examName,
                           @RequestParam int classId,
                           @RequestParam int durationMin,
                           @RequestParam(defaultValue = "false") boolean allowMultiple,
                           @RequestParam(defaultValue = "true") boolean publishScore,
                           @RequestParam(defaultValue = "true") boolean allowReview,
                           @RequestParam(required = false) int[] questionIds,
                           HttpSession session, Model model) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";

            if (questionIds == null || questionIds.length == 0) {
                model.addAttribute("error", "Vui lòng chọn ít nhất 1 câu hỏi để tạo đề!");
                model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
                return "teacher/exam-create";
            }

            Exam exam = new Exam();
            exam.setExamName(examName);
            exam.setClassId(classId);
            exam.setTeacherId(teacher.getUserId());
            exam.setDurationMin(durationMin);
            exam.setAllowMultiple(allowMultiple);
            exam.setPublishScore(publishScore);
            exam.setAllowReview(allowReview);
            int examId = examDAO.createExam(exam);
            
            if (examId > 0) {
                for (int i = 0; i < questionIds.length; i++) {
                    examDAO.addQuestionToExam(examId, questionIds[i], i + 1);
                }
                return "redirect:/teacher/exams";
            } else {
                model.addAttribute("error", "Lỗi CSDL: Không thể tạo đề thi.");
                model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
                return "teacher/exam-create";
            }
        } catch (Exception e) {
            e.printStackTrace();
            User teacher = getTeacher(session);
            model.addAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            if (teacher != null) {
                model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
            }
            return "teacher/exam-create";
        }
    }

    @GetMapping("/results/{examId}")
    public String viewResults(@PathVariable int examId, HttpSession session, Model model) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";

            List<Result> results = resultDAO.getResultsByExam(examId);
            Exam exam = examDAO.getExamWithQuestions(examId);
            
            if (exam == null || exam.getTeacherId() != teacher.getUserId()) {
                return "redirect:/teacher/exams";
            }
            
            model.addAttribute("results", results);
            model.addAttribute("exam", exam);
            return "teacher/exam-results";
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi tải kết quả: " + e.getMessage());
            return "teacher/exam-results"; // Hoặc một trang báo lỗi chung
        }
    }

@PostMapping(value = "/results/generate-ai-review", produces = "text/plain;charset=UTF-8")
    @ResponseBody
    public String generateAiReview(@RequestParam int resultId) {
        try {
            Result r = resultDAO.getResultById(resultId);
            if (r == null) return "Không tìm thấy kết quả bài thi.";
            
            String aiReview = geminiService.evaluateStudentPerformance(
                r.getStudentName(), r.getScore(), r.getTotalQ(), r.getExamName()
            );
            resultDAO.updateAiReview(resultId, aiReview);
            return aiReview;
        } catch (Exception e) {
            return "Lỗi gọi AI: " + e.getMessage();
        }
    }

    @GetMapping("/edit/{examId}")
    public String editForm(@PathVariable int examId, HttpSession session, Model model) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";
            
            Exam exam = examDAO.getExamWithQuestions(examId);
            if (exam != null && exam.getTeacherId() == teacher.getUserId()) {
                model.addAttribute("exam", exam);
                model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
                return "teacher/exam-edit";
            }
            return "redirect:/teacher/exams";
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            return "redirect:/teacher/exams";
        }
    }

    @PostMapping("/edit/{examId}")
    public String doEdit(@PathVariable int examId,
                         @RequestParam String examName,
                         @RequestParam int classId,
                         @RequestParam int durationMin,
                         @RequestParam(defaultValue = "false") boolean isActive,
                         @RequestParam(defaultValue = "false") boolean allowMultiple,
                         @RequestParam(defaultValue = "true") boolean publishScore,
                         @RequestParam(defaultValue = "true") boolean allowReview,
                         @RequestParam(required = false) int[] questionIds,
                         HttpSession session, Model model) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";

            Exam exam = examDAO.getExamWithQuestions(examId);
            if (exam != null && exam.getTeacherId() == teacher.getUserId()) {
                
                if (questionIds == null || questionIds.length == 0) {
                    model.addAttribute("error", "Vui lòng chọn ít nhất 1 câu hỏi cho đề thi!");
                    model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
                    model.addAttribute("exam", exam);
                    return "teacher/exam-edit";
                }

                exam.setExamName(examName);
                exam.setClassId(classId);
                exam.setDurationMin(durationMin);
                exam.setActive(isActive);
                exam.setAllowMultiple(allowMultiple);
                exam.setPublishScore(publishScore);
                exam.setAllowReview(allowReview);

                boolean updated = examDAO.updateExam(exam, questionIds);
                if(!updated) {
                   model.addAttribute("error", "Không thể cập nhật đề thi vào CSDL.");
                   model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
                   model.addAttribute("exam", exam);
                   return "teacher/exam-edit";
                }
            }
            return "redirect:/teacher/exams";
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi hệ thống khi cập nhật: " + e.getMessage());
            try {
                User teacher = getTeacher(session);
                if (teacher != null) {
                    model.addAttribute("allQuestions", questionDAO.getByTeacher(teacher.getUserId()));
                }
                // Nếu chưa khởi tạo exam (nếu lỗi ném ra trước khi có exam) thì thử lấy từ examId
                Exam catchExam = examDAO.getExamWithQuestions(examId);
                if (catchExam != null) {
                    model.addAttribute("exam", catchExam);
                }
            } catch (Exception ex) {}
            return "teacher/exam-edit";
        }
    }

    @GetMapping("/delete/{examId}")
    public String deleteExam(@PathVariable int examId, HttpSession session) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";

            Exam exam = examDAO.getExamWithQuestions(examId);
            if (exam != null && exam.getTeacherId() == teacher.getUserId()) {
                examDAO.deleteExam(examId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "redirect:/teacher/exams";
    }

    @GetMapping("/export-preview/{examId}")
    public String exportPreview(@PathVariable int examId, HttpSession session, Model model) {
        try {
            User teacher = getTeacher(session);
            if (teacher == null) return "redirect:/login";
            
            Exam exam = examDAO.getExamWithQuestions(examId);
            if (exam != null && exam.getTeacherId() == teacher.getUserId()) {
                model.addAttribute("exam", exam);
                return "teacher/export-preview";
            }
            return "redirect:/teacher/exams";
        } catch (Exception e) {
            return "redirect:/teacher/exams";
        }
    }

    @PostMapping("/export")
    public void exportPdf(@RequestParam int examId, 
                          @RequestParam String schoolName,
                          @RequestParam String examTitle,
                          @RequestParam String examDate,
                          @RequestParam int durationMin,
                          @RequestParam String examCode,
                          HttpServletResponse response) {
        try {
            Exam exam = examDAO.getExamWithQuestions(examId);
            PdfExportService pdfService = new PdfExportService();
            File pdfFile = pdfService.exportExamToPdf(exam, schoolName, examTitle, examDate, durationMin, examCode);

            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=\"exam_" + examId + ".pdf\"");
            
            Files.copy(pdfFile.toPath(), response.getOutputStream());
            response.getOutputStream().flush();
        } catch (Exception e) {
            e.printStackTrace();
            try {
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().write("<div style='font-family:sans-serif; padding: 20px;'><h3 style='color:red;'><i class='bx bx-error'></i> Lỗi biên dịch PDF</h3><p>" + e.getMessage() + "</p><a href='/OnlineExamSystem/teacher/exams'>Quay lại</a></div>");
            } catch (Exception ex) {}
        }
    }
}