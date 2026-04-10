package com.prj301.controller;

import com.prj301.dao.QuestionDAO;
import com.prj301.model.Question;
import com.prj301.model.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/teacher/questions")
public class QuestionController {

    private final QuestionDAO questionDAO = new QuestionDAO();

    // Kiểm tra session Teacher
    private User getTeacher(HttpSession session) {
        User u = (User) session.getAttribute("currentUser");
        if (u == null || !u.getRole().equals("Teacher")) return null;
        return u;
    }

    @GetMapping("")
public String list(@RequestParam(required = false) String category, HttpSession session, Model model) {
    User teacher = getTeacher(session);
    if (teacher == null) return "redirect:/login";
    
    // Lấy danh sách Categories để nhét vào Dropdown
    model.addAttribute("categories", questionDAO.getCategoriesByTeacher(teacher.getUserId()));
    
    // Lọc theo Category nếu có
    if (category != null && !category.isEmpty()) {
        model.addAttribute("questions", questionDAO.getByTeacherAndCategory(teacher.getUserId(), category));
        model.addAttribute("selectedCategory", category);
    } else {
        model.addAttribute("questions", questionDAO.getByTeacher(teacher.getUserId()));
    }
    return "teacher/question-list";
}

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("question", new Question());
        return "teacher/question-form";
    }

    @PostMapping("/add")
    public String doAdd(@ModelAttribute Question question, HttpSession session) {
        User teacher = getTeacher(session);
        if (teacher == null) return "redirect:/login";
        question.setTeacherId(teacher.getUserId());
        questionDAO.insert(question);
        return "redirect:/teacher/questions";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable int id, Model model) {
        model.addAttribute("question", questionDAO.getById(id));
        return "teacher/question-form";
    }

    @PostMapping("/edit/{id}")
    public String doEdit(@PathVariable int id, @ModelAttribute Question question) {
        question.setQuestionId(id);
        questionDAO.update(question);
        return "redirect:/teacher/questions";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable int id) {
        questionDAO.delete(id);
        return "redirect:/teacher/questions";
    }
}
