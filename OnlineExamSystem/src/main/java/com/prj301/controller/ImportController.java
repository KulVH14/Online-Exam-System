package com.prj301.controller;

import com.prj301.dao.ExamDAO;
import com.prj301.dao.QuestionDAO;
import com.prj301.model.Exam;
import com.prj301.model.Question;
import com.prj301.model.User;
import com.prj301.service.PandocService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.util.List;

@Controller
@RequestMapping("/teacher/import")
public class ImportController {

    private final PandocService pandocService = new PandocService();
    private final QuestionDAO questionDAO = new QuestionDAO();
    private final ExamDAO examDAO = new ExamDAO();
    private final com.prj301.dao.ClassDAO classDAO = new com.prj301.dao.ClassDAO();

    @GetMapping("")
    public String importPage() {
        return "teacher/import";
    }

    // Bước 1: Nhận file Word, dịch sang Markdown và đẩy ra Preview
    @PostMapping("/upload")
    public String handleUpload(@RequestParam("file") MultipartFile file, 
                               HttpSession session, Model model) {
        User teacher = (User) session.getAttribute("currentUser");
        if (teacher == null) return "redirect:/login";

        try {
            File tempDir = new File(System.getProperty("java.io.tmpdir"), "exam_imports");
            tempDir.mkdirs();
            File tempFile = new File(tempDir, file.getOriginalFilename());
            file.transferTo(tempFile);

            // Dùng Pandoc convert sang Text (Markdown)
            String rawMarkdown = pandocService.convertDocxToMarkdown(tempFile);
            
            // Parse thử lần 1
            List<Question> questions = pandocService.parseMarkdown(rawMarkdown, teacher.getUserId());
            
            // Lưu vào session để sang trang preview xử lý tiếp
            session.setAttribute("rawMarkdown", rawMarkdown);
            session.setAttribute("parsedQuestions", questions);

            return "redirect:/teacher/import/preview";

        } catch (Exception e) {
            model.addAttribute("error", "Lỗi dịch file (Pandoc): " + e.getMessage());
            return "teacher/import";
        }
    }

    // Bước 2: Render trang Preview chia đôi màn hình
    @GetMapping("/preview")
    public String previewPage(HttpSession session, Model model) {
        User teacher = (User) session.getAttribute("currentUser");
        if (teacher == null) return "redirect:/login";
        
        if (session.getAttribute("rawMarkdown") == null) {
            return "redirect:/teacher/import";
        }
        
        // Thêm danh sách lớp giáo viên này phụ trách để chọn trong dropdown
        model.addAttribute("teacherClasses", classDAO.getClassesByTeacher(teacher.getUserId()));
        
        return "teacher/import-preview";
    }

    // Bước 3: Nút "Cập nhật Preview" (Khi giáo viên sửa text thô bên trái)
    @PostMapping("/preview/update")
    public String updatePreview(@RequestParam("rawMarkdown") String updatedMarkdown, 
                                HttpSession session) {
        User teacher = (User) session.getAttribute("currentUser");
        
        // Parse lại từ đoạn text giáo viên vừa sửa tay
        List<Question> questions = pandocService.parseMarkdown(updatedMarkdown, teacher.getUserId());
        
        // Cập nhật lại session
        session.setAttribute("rawMarkdown", updatedMarkdown);
        session.setAttribute("parsedQuestions", questions);
        
        return "redirect:/teacher/import/preview";
    }

    // Bước 4: Lưu chính thức vào Database (Và tạo Đề thi nếu được yêu cầu)
    // Bước 4: Lưu chính thức vào Database (Cập nhật để bắt đáp án ghi đè)
    @PostMapping("/save")
    public String saveImport(
            @RequestParam("category") String category,
            @RequestParam(value = "createExam", required = false) String createExam,
            @RequestParam(value = "examName", required = false) String examName,
            @RequestParam(value = "classId", required = false, defaultValue = "0") int classId,
            jakarta.servlet.http.HttpServletRequest request, // Thêm dòng này để đọc các input động
            HttpSession session, Model model) {
        
        User teacher = (User) session.getAttribute("currentUser");
        @SuppressWarnings("unchecked")
        List<Question> questions = (List<Question>) session.getAttribute("parsedQuestions");
        
        if (questions == null || questions.isEmpty()) {
            return "redirect:/teacher/import";
        }

        int examId = -1;

        if ("true".equals(createExam)) {
            Exam exam = new Exam();
            exam.setExamName(examName);
            exam.setClassId(classId);
            exam.setTeacherId(teacher.getUserId());
            exam.setDurationMin(45); 
            exam.setAllowMultiple(false);
            examId = examDAO.createExam(exam); 
        }

        int savedCount = 0;

        for (int i = 0; i < questions.size(); i++) {
            Question q = questions.get(i);
            
            // LẤY ĐÁP ÁN GHI ĐÈ TỪ GIAO DIỆN PREVIEW
            String overrideAns = request.getParameter("correct_" + i);
            if (overrideAns != null && !overrideAns.isEmpty()) {
                q.setCorrectAns(overrideAns); // Đè lại đáp án nếu giáo viên có click chọn lại trên UI
            }
            
            q.setCategory(category); 
            
            int newQuestionId = questionDAO.insertAndGetId(q);
            if (newQuestionId > 0) {
                savedCount++;
                if (examId > 0) {
                    examDAO.addQuestionToExam(examId, newQuestionId, i + 1);
                }
            }
        }

        session.removeAttribute("rawMarkdown");
        session.removeAttribute("parsedQuestions");
        
        String msg = "Import thành công " + savedCount + " câu hỏi vào thư mục [" + category + "].";
        if (examId > 0) {
            msg += " Đã tự động khởi tạo Đề thi: " + examName;
        }
        
        model.addAttribute("message", msg);
        return "teacher/import";
    }
}