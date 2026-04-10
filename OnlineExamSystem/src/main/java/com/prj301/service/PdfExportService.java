package com.prj301.service;

import com.prj301.model.Exam;
import com.prj301.model.Question;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

public class PdfExportService {

    // Hàm "thanh trừng" các ký tự Unicode toán học và ký tự đặc biệt gây crash LaTeX
    private String safeLatex(String text) {
        if (text == null) return "";
        return text.replace("≠", "\\neq ")
                   .replace("⇔", "\\Leftrightarrow ")
                   .replace("⇒", "\\Rightarrow ")
                   .replace("±", "\\pm ")
                   .replace("≤", "\\le ")
                   .replace("≥", "\\ge ")
                   .replace("×", "\\times ")
                   .replace("÷", "\\div ")
                   .replace("π", "\\pi ")
                   .replace("°", "^\\circ ")
                   // Quan trọng: Thay thế dấu % thành \% để pdflatex không hiểu lầm là Comment
                   .replaceAll("(?<!\\\\)%", "\\\\%");
    }

    public File exportExamToPdf(Exam exam, String schoolName, String examTitle, String examDate, int durationMin, String examCode) throws Exception {
        StringBuilder texContent = new StringBuilder();
        texContent.append("\\documentclass[12pt,a4paper]{article}\n");
        texContent.append("\\usepackage[utf8]{vietnam}\n");
        texContent.append("\\usepackage{tgpagella}\n"); 
        texContent.append("\\usepackage{amsmath,amssymb,amsfonts}\n");
        texContent.append("\\usepackage[left=1.5cm,right=1.5cm,top=2cm,bottom=2cm]{geometry}\n");
        texContent.append("\\usepackage{multicol}\n"); 
        texContent.append("\\usepackage{lastpage}\n"); 
        
        // Tiêm vắc-xin cho pdflatex để nó không chết nếu lỡ còn sót Unicode ở đâu đó
        texContent.append("\\DeclareUnicodeCharacter{2260}{\\neq}\n");
        texContent.append("\\DeclareUnicodeCharacter{21D4}{\\Leftrightarrow}\n");
        texContent.append("\\DeclareUnicodeCharacter{21D2}{\\Rightarrow}\n");
        texContent.append("\\DeclareUnicodeCharacter{00B1}{\\pm}\n");

        texContent.append("\\begin{document}\n");
        
        texContent.append("\\noindent\n");
        texContent.append("\\begin{minipage}[t]{0.35\\textwidth}\n");
        texContent.append("\\centering\n");
        // Dùng safeLatex cho mọi đầu vào
        texContent.append("\\textbf{").append(safeLatex(schoolName.toUpperCase())).append("}\\\\\n");
        texContent.append("\\vspace{0cm}");
        texContent.append("\\rule{4cm}{0.5pt}\\\\\n");
        texContent.append("\\vspace{0.15cm}\n");
        texContent.append("\\textbf{ĐỀ THI CHÍNH THỨC}\\\\\n");
        texContent.append("\\textit{(Đề thi có \\pageref{LastPage} trang)}\n");
        texContent.append("\\end{minipage}%\n");
        texContent.append("\\hfill\n");
        texContent.append("\\begin{minipage}[t]{0.64\\textwidth}\n");
        texContent.append("\\centering\n");
        texContent.append("\\textbf{").append(safeLatex(examTitle.toUpperCase())).append("}\\\\\n");
        texContent.append("Ngày khảo sát: ").append(safeLatex(examDate)).append("\\\\\n");
        texContent.append("\\textit{Thời gian làm bài: ").append(durationMin).append(" phút (Không kể thời gian giao đề)}\n");
        texContent.append("\\end{minipage}\n\n");

        texContent.append("\\vspace{0.5cm}\n");
        texContent.append("\\noindent\n");
        texContent.append("\\textbf{Họ tên thí sinh:} \\dotfill \\framebox[4cm]{\\textbf{Mã đề thi: ").append(safeLatex(examCode)).append("}} \\\\\n");
        texContent.append("\\textbf{Số báo danh:} \\dotfill \\hspace{4.2cm}\n\n");

        texContent.append("\\vspace{0.2cm}\n");
        texContent.append("\\noindent\\rule{\\textwidth}{0.5pt}\n");
        texContent.append("\\vspace{0.2cm}\n\n");

        int count = 1;
        for (Question q : exam.getQuestions()) {
            texContent.append("\\noindent\\textbf{Câu ").append(count++).append(".} ").append(safeLatex(q.getContent())).append("\n\n");
            
            // 1. Tính toán độ dài tối đa của các đáp án
            String optA = q.getOptionA() != null ? q.getOptionA() : "";
            String optB = q.getOptionB() != null ? q.getOptionB() : "";
            String optC = q.getOptionC() != null ? q.getOptionC() : "";
            String optD = q.getOptionD() != null ? q.getOptionD() : "";

            int maxLen = 0;
            int[] lengths = {optA.length(), optB.length(), optC.length(), optD.length()};
            for (int len : lengths) {
                if (len > maxLen) maxLen = len;
            }

            // 2. Quyết định số cột dựa trên độ dài
            int cols = 1; // Mặc định 1 cột nếu có đáp án cực dài
            if (maxLen < 20) {
                cols = 4; // Đáp án rất ngắn (ví dụ: A. 1, B. 2)
            } else if (maxLen < 60) {
                cols = 2; // Đáp án vừa phải, 2 cột là đẹp
            }

            // 3. Đổ dữ liệu vào LaTeX theo số cột tương ứng
            if (cols == 4) {
                texContent.append("\\begin{multicols}{4}\n");
                texContent.append("\\noindent \\textbf{A.} ").append(safeLatex(optA)).append("\n\n");
                texContent.append("\\noindent \\textbf{B.} ").append(safeLatex(optB)).append("\n\n");
                texContent.append("\\noindent \\textbf{C.} ").append(safeLatex(optC)).append("\n\n");
                texContent.append("\\noindent \\textbf{D.} ").append(safeLatex(optD)).append("\n\n");
                texContent.append("\\end{multicols}\n");
            } else if (cols == 2) {
                // LaTeX multicols sẽ tự động điền từ trên xuống, cột trái sang cột phải.
                // Viết A, C trước để LaTeX tự đẩy A, C vào cột 1 và B, D vào cột 2
                // Kết quả hiển thị: A nằm cạnh B, C nằm cạnh D
                texContent.append("\\begin{multicols}{2}\n");
                texContent.append("\\noindent \\textbf{A.} ").append(safeLatex(optA)).append("\n\n");
                texContent.append("\\noindent \\textbf{C.} ").append(safeLatex(optC)).append("\n\n");
                texContent.append("\\noindent \\textbf{B.} ").append(safeLatex(optB)).append("\n\n");
                texContent.append("\\noindent \\textbf{D.} ").append(safeLatex(optD)).append("\n\n");
                texContent.append("\\end{multicols}\n");
            } else {
                // Trường hợp 1 cột (đáp án dài), chỉ cần rải từ trên xuống
                texContent.append("\\noindent \\textbf{A.} ").append(safeLatex(optA)).append("\\\\\n");
                texContent.append("\\noindent \\textbf{B.} ").append(safeLatex(optB)).append("\\\\\n");
                texContent.append("\\noindent \\textbf{C.} ").append(safeLatex(optC)).append("\\\\\n");
                texContent.append("\\noindent \\textbf{D.} ").append(safeLatex(optD)).append("\n\n");
            }
            
            texContent.append("\\vspace{0.1cm}\n\n");
        }
        texContent.append("\\begin{center}\\textbf{---Hết---}\\end{center}\n");
        texContent.append("\\end{document}");

        File tempDir = new File(System.getProperty("java.io.tmpdir"), "exam_export");
        tempDir.mkdirs();
        File texFile = new File(tempDir, "exam_" + exam.getExamId() + ".tex");
        File logFile = new File(tempDir, "latex_error_log.txt");
        
        try (FileWriter writer = new FileWriter(texFile, StandardCharsets.UTF_8)) {
            writer.write(texContent.toString());
        }

        if(logFile.exists()) logFile.delete();

        // Chạy lần 1
        ProcessBuilder pb1 = new ProcessBuilder(
            "pdflatex", "-interaction=nonstopmode", "-halt-on-error", 
            "-output-directory=" + tempDir.getAbsolutePath(), texFile.getAbsolutePath()
        );
        pb1.redirectErrorStream(true); 
        pb1.redirectOutput(logFile);
        pb1.start().waitFor(); 

        // Chạy lần 2
        ProcessBuilder pb2 = new ProcessBuilder(
            "pdflatex", "-interaction=nonstopmode", "-halt-on-error", 
            "-output-directory=" + tempDir.getAbsolutePath(), texFile.getAbsolutePath()
        );
        pb2.redirectErrorStream(true); 
        pb2.redirectOutput(ProcessBuilder.Redirect.appendTo(logFile)); 
        Process process2 = pb2.start();

        int exitCode = process2.waitFor();
        File pdfFile = new File(tempDir, "exam_" + exam.getExamId() + ".pdf");
        
        // NẾU CÓ LỖI, BÁO CÁO CHI TIẾT TỪ FILE LOG LÊN TRÌNH DUYỆT
        if (!pdfFile.exists() || exitCode != 0) {
            String fullLog = Files.readString(logFile.toPath());
            String[] lines = fullLog.split("\n");
            StringBuilder shortLog = new StringBuilder();
            int start = Math.max(0, lines.length - 20); // Lấy 20 dòng cuối cùng để biết lỗi ở đâu
            for(int i = start; i < lines.length; i++) {
                shortLog.append(lines[i].replace("<", "&lt;").replace(">", "&gt;")).append("<br>");
            }
            throw new Exception("Có cú pháp lỗi khiến PDFLaTeX không biên dịch được.<br><b>Chi tiết lỗi từ hệ thống:</b><br><code style='color:black; background:#ffeded; display:block; padding:10px;'>" + shortLog.toString() + "</code>");
        }
        
        return pdfFile;
    }
}