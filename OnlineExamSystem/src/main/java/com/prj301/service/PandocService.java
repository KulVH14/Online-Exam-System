package com.prj301.service;

import com.prj301.model.Question;

import java.io.*;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.regex.*;

public class PandocService {

    private static final String PYTHON_TOOLS_DIR = "C:\\PRJ301\\python_tools";
    private static final String PYTHON_SCRIPT_NAME = "preprocess_docx.py";

    public String convertDocxToMarkdown(File docxFile) throws Exception {
        String outputDir = docxFile.getParent();
        File processedDocx = new File(outputDir, "processed_" + docxFile.getName());
        
        File pythonDir = new File(PYTHON_TOOLS_DIR);
        File pythonScript = new File(pythonDir, PYTHON_SCRIPT_NAME);

        if (!pythonScript.exists()) {
            throw new Exception("CRITICAL ERROR: Không tìm thấy script Python tại: " + pythonScript.getAbsolutePath());
        }

        File pyLogFile = new File(outputDir, "python_log.txt");
        ProcessBuilder pyPb = new ProcessBuilder(
            "python", 
            pythonScript.getName(),
            docxFile.getAbsolutePath(),
            processedDocx.getAbsolutePath()
        );
        pyPb.directory(pythonDir); 
        pyPb.environment().put("PYTHONIOENCODING", "UTF-8"); 
        pyPb.redirectErrorStream(true);
        pyPb.redirectOutput(pyLogFile); 
        
        Process pyProcess = pyPb.start();
        boolean pyFinished = pyProcess.waitFor(15, TimeUnit.SECONDS);
        
        if (!pyFinished) {
            pyProcess.destroyForcibly();
            throw new Exception("Lỗi: Xử lý Python bị treo quá 15 giây. Đã ép buộc dừng!");
        }

        File fileToPandoc = processedDocx.exists() ? processedDocx : docxFile;
        File pandocLogFile = new File(outputDir, "pandoc_log.txt");
        
        ProcessBuilder pb = new ProcessBuilder(
            "pandoc",
            fileToPandoc.getAbsolutePath(),
            "-t", "markdown",
            "--wrap=none", 
            "--extract-media=" + outputDir,
            "-o", outputDir + "/output.md"
        );
        pb.redirectErrorStream(true);
        pb.redirectOutput(pandocLogFile); 

        Process process = pb.start();
        boolean pandocFinished = process.waitFor(15, TimeUnit.SECONDS);
        
        if (!pandocFinished) {
            process.destroyForcibly();
            throw new Exception("Lỗi: Pandoc bị treo quá 15 giây. Đã ép buộc dừng!");
        }

        File mdFile = new File(outputDir, "output.md");
        if (!mdFile.exists() || process.exitValue() != 0) {
            throw new Exception("Pandoc thất bại.");
        }

        return Files.readString(mdFile.toPath());
    }

    public List<Question> parseMarkdown(String markdown, int teacherId) {
        List<Question> questions = new ArrayList<>();

        // =====================================================================
        // BƯỚC 1: DỌN DẸP & KHÔI PHỤC LATEX TỪ RÁC CỦA PANDOC
        // =====================================================================
        markdown = markdown.replaceAll("(?m)^>\\s*", ""); // Xóa dấu blockquote >
        markdown = markdown.replace("**", ""); // Xóa in đậm
        
        // Khôi phục các ký tự bị Pandoc escape sai
        markdown = markdown.replace("\\$", "$");   
        markdown = markdown.replace("\\^", "^");
        markdown = markdown.replace("\\_", "_");
        markdown = markdown.replace("\\*", "*");

        // [QUAN TRỌNG NHẤT] - Ép toàn bộ $$ thành $
        // Xóa sổ Display Mode để công thức nằm ngoan ngoãn trên 1 dòng ngang, không nhảy loạn xạ
        markdown = markdown.replaceAll("\\${2,}", "\\$");

        // Khôi phục dấu backslash cho lệnh LaTeX (\frac, \left, \right...)
        markdown = markdown.replace("\\\\", "\\"); 
        
        // Cứu lại format gạch chân đáp án
        markdown = markdown.replaceAll("(?i)\\[([ABCD])\\]\\{\\.underline\\}", "<u>$1</u>");
// 2. [MỚI THÊM] Lột sạch các thẻ span rác của Pandoc (VD: [nội dung]{.mark} -> nội dung)
        markdown = markdown.replaceAll("\\[(.*?)\\]\\{\\.[\\w-]+\\}", "$1");

        // Khôi phục các ký tự bị Pandoc escape sai
        markdown = markdown.replace("\\$", "$");   
        markdown = markdown.replace("\\^", "^");
        markdown = markdown.replace("\\_", "_");
        markdown = markdown.replace("\\*", "*");
        markdown = markdown.replace("\\[", "["); // Lột bỏ dấu \ trước ngoặc vuông mở
        markdown = markdown.replace("\\]", "]"); // Lột bỏ dấu \ trước ngoặc vuông đóng
        markdown = markdown.replace("\\sqrt[]", "\\sqrt"); // Dọn luôn cái ngoặc rỗng cho công thức nó gọn
      
// THÊM ĐÚNG DÒNG NÀY ĐỂ FIX LỖI ĐẠO HÀM NHÉ:
markdown = markdown.replace("\\'", "'");
        // Ép toàn bộ $$ thành $ để KaTeX hiển thị thẳng hàng, không bị nhảy dòng
        markdown = markdown.replaceAll("\\${2,}", "\\$");

        // Khôi phục dấu backslash cho lệnh LaTeX (\frac, \left, \right...)
        markdown = markdown.replace("\\\\", "\\");
        // =====================================================================
        // BƯỚC 2: BÓC TÁCH CÂU HỎI & ĐÁP ÁN
        // =====================================================================
        String[] blocks = markdown.split("(?i)(?=\\s*Câu\\s*\\d+)");

        for (String block : blocks) {
            if (!block.toLowerCase().contains("câu")) continue;
            
            try {
                Question q = new Question();
                q.setTeacherId(teacherId);
                q.setDifficulty("Medium");
                q.setCategory("Chưa phân loại");

                // Bắt độ khó
                Matcher mDiff = Pattern.compile("_(NB|TH|VD|VDC)_", Pattern.CASE_INSENSITIVE).matcher(block);
                if (mDiff.find()) {
                    String diff = mDiff.group(1).toUpperCase();
                    if (diff.equals("NB") || diff.equals("TH")) q.setDifficulty("Easy");
                    else if (diff.equals("VD")) q.setDifficulty("Medium");
                    else if (diff.equals("VDC")) q.setDifficulty("Hard");
                    block = block.replaceFirst("(?i)_(NB|TH|VD|VDC)_", "").trim();
                }

                // Lấy nội dung câu hỏi
                Pattern pContent = Pattern.compile("(?i)\\s*Câu\\s*\\d+[:\\.]?\\s*(.+?)(?=\\s*(?:<u>)?\\s*A\\s*(?:</u>)?\\s*[\\.\\)])", Pattern.DOTALL);
                Matcher mContent = pContent.matcher(block);
                if (mContent.find()) {
                    q.setContent(mContent.group(1).trim());
                }

                // Lấy đáp án A, B, C, D (ngang hàng)
                q.setOptionA(cleanOption(extractOption(block, "A", "B")));
                q.setOptionB(cleanOption(extractOption(block, "B", "C")));
                q.setOptionC(cleanOption(extractOption(block, "C", "D")));
                q.setOptionD(cleanOption(extractLastOption(block, "D")));

                // Bắt đáp án đúng (Hỗ trợ cả 2 dạng: <u>A</u> hoặc Chọn A)
                Pattern pAnsExplicit = Pattern.compile("(?i)Chọn\\s*[:]?\\s*([ABCD])");
                Matcher mAnsExplicit = pAnsExplicit.matcher(block);
                
                if (mAnsExplicit.find()) {
                    q.setCorrectAns(mAnsExplicit.group(1).toUpperCase());
                } else if (block.contains("<u>A</u>")) { q.setCorrectAns("A"); }
                  else if (block.contains("<u>B</u>")) { q.setCorrectAns("B"); }
                  else if (block.contains("<u>C</u>")) { q.setCorrectAns("C"); }
                  else if (block.contains("<u>D</u>")) { q.setCorrectAns("D"); }
                  else { q.setCorrectAns("A"); }

                // Bắt lời giải
                Pattern pExp = Pattern.compile("(?i)Lời giải\\s*\\n+(.+)", Pattern.DOTALL);
                Matcher mExp = pExp.matcher(block);
                if (mExp.find()) {
                    String explanation = mExp.group(1).trim();
                    explanation = explanation.replaceAll("(?i)^Chọn\\s*[:]?\\s*[ABCD]\\s*[\\.\\:]?\\s*\\n*", "").trim();
                    q.setExplanation(explanation);
                }

                if (q.getContent() != null && !q.getContent().isEmpty()) {
                    questions.add(q);
                }

            } catch (Exception e) {
                System.err.println("Lỗi bóc tách block: " + e.getMessage());
            }
        }
        return questions;
    }

    private String extractOption(String block, String currentOpt, String nextOpt) {
        String regex = "(?i)(?:<u>)?\\s*" + currentOpt + "\\s*(?:</u>)?\\s*[\\.\\)]\\s*(.+?)(?=\\s*(?:<u>)?\\s*" + nextOpt + "\\s*(?:</u>)?\\s*[\\.\\)])";
        Pattern p = Pattern.compile(regex, Pattern.DOTALL);
        Matcher m = p.matcher(block);
        if (m.find()) return m.group(1).trim();
        return "";
    }

    private String extractLastOption(String block, String currentOpt) {
        String regex = "(?i)(?:<u>)?\\s*" + currentOpt + "\\s*(?:</u>)?\\s*[\\.\\)]\\s*(.+?)(?=\\n\\s*Lời giải|$)";
        Pattern p = Pattern.compile(regex, Pattern.DOTALL);
        Matcher m = p.matcher(block);
        if (m.find()) return m.group(1).trim();
        return "";
    }

    // Hàm Dọn dẹp đáp án
    private String cleanOption(String opt) {
        if (opt == null) return "";
        return opt.replaceAll("(?i)(?:</u>|</ins>|</span>)$", "")
                  .replaceAll("^\\.", "")
                  .replaceAll("\\s*\\.$", "") // Xóa dấu chấm dư thừa ở cuối cùng (VD: $x=1$ .)
                  .replaceAll("\\n+", " ")    // QUAN TRỌNG: Dồn các dòng xuống dòng sai về 1 dòng ngang
                  .trim();
    }
}