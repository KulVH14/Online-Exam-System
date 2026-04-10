package com.prj301.service;

import com.fasterxml.jackson.core.JsonParser;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.prj301.model.Question;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.http.*;
import java.time.Duration;
import java.util.*;

public class GeminiService {

    private static final String API_KEY;
    private static final String GEMINI_URL =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=";

    static {
        try {
            Properties props = new Properties();
            InputStream is = GeminiService.class.getClassLoader()
                                                .getResourceAsStream("db.properties");
            props.load(is);
            API_KEY = props.getProperty("gemini.api.key");
        } catch (IOException e) {
            throw new RuntimeException("Không load được gemini.api.key", e);
        }
    }

    private final HttpClient httpClient = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(30))
            .build();
            
    private final ObjectMapper mapper = new ObjectMapper()
            .configure(JsonParser.Feature.ALLOW_UNQUOTED_CONTROL_CHARS, true);

    private List<Question> createErrorList(String errorMsg) {
        Question q = new Question();
        q.setCategory("🚨 Lỗi Hệ Thống");
        q.setContent("Hệ thống bắt được lỗi chi tiết:\n" + errorMsg);
        q.setOptionA("Lỗi");
        q.setOptionB("Lỗi");
        q.setOptionC("Lỗi");
        q.setOptionD("Lỗi");
        q.setCorrectAns("A");
        q.setDifficulty("Hard");
        q.setExplanation("Đọc lỗi bên trên để biết lý do code chết cứng.");
        List<Question> list = new ArrayList<>();
        list.add(q);
        return list;
    }

    public List<Question> generateQuestions(String prompt) {
        String systemInstruction = """
            Bạn là giáo viên toán. Hãy tạo câu hỏi trắc nghiệm theo yêu cầu.
            BẮT BUỘC TRẢ VỀ DUY NHẤT MỘT MẢNG JSON. Không markdown, không text.
            Trong JSON, các dấu gạch chéo ngược của LaTeX PHẢI được escape (ví dụ: dùng \\\\int thay vì \\int).
            [
              {
                "category": "Tên chủ đề",
                "content": "Nội dung câu hỏi ($...$ cho LaTeX)",
                "option_a": "A", "option_b": "B", "option_c": "C", "option_d": "D",
                "correct_ans": "A",
                "explanation": "Lời giải",
                "difficulty": "Hard"
              }
            ]
            """;

        String fullPrompt = systemInstruction + "\n\nYêu cầu: " + prompt;

        try {
            Map<String, Object> requestMap = Map.of(
                "contents", List.of(Map.of("parts", List.of(Map.of("text", fullPrompt)))),
                "generationConfig", Map.of(
                    "temperature", 0.7,
                    "responseMimeType", "application/json" // Chìa khóa vàng giúp AI tự lo escape
                )
            );
            String requestBody = mapper.writeValueAsString(requestMap);

            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(GEMINI_URL + API_KEY))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                    .build();

            HttpResponse<String> response = httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString()).join();

            if (response.statusCode() != 200) {
                return createErrorList("HTTP " + response.statusCode() + " - " + response.body());
            }

            JsonNode root = mapper.readTree(response.body());
            
            if (!root.has("candidates") || root.path("candidates").isEmpty()) {
                return createErrorList("Gemini trả về rỗng. Nội dung bị chặn hoặc API lỗi: " + response.body());
            }

            String text = root.path("candidates").get(0)
                              .path("content").path("parts").get(0)
                              .path("text").asText();

            String rawText = text;
            int startIndex = text.indexOf('[');
            int endIndex = text.lastIndexOf(']');
            if (startIndex != -1 && endIndex != -1 && startIndex < endIndex) {
                text = text.substring(startIndex, endIndex + 1);
            } else {
                return createErrorList("Không tìm thấy JSON Array trong phản hồi.\nRaw Text:\n" + rawText);
            }

            try {
                // Đã gỡ bỏ đoạn regex phá hoại, truyền thẳng JSON chuẩn của Gemini vào
                return parseQuestions(text);
            } catch (Exception parseEx) {
                return createErrorList("Lỗi Jackson Parse JSON: " + parseEx.getMessage() + "\n\nChuỗi JSON gây lỗi:\n" + text);
            }

        } catch (Exception e) {
            return createErrorList("Lỗi Exception lúc gọi HTTP Request: " + e.toString());
        }
    }

    public String explainToStudent(String studentQuestion) {
    // Thêm câu lệnh cấm dùng table và ký tự đặc biệt
    String systemInstruction = "Bạn là gia sư toán tận tâm. Giải thích ngắn gọn, rõ ràng. Dùng LaTeX ($...$) cho công thức. QUAN TRỌNG: Tuyệt đối KHÔNG dùng bảng (table) markdown, KHÔNG dùng các ký tự trang trí lạ. Hãy trình bày bằng văn bản thuần túy và ngắt dòng hợp lý.";
    String fullPrompt = systemInstruction + "\n\nCâu hỏi: " + studentQuestion;
    return callGeminiApi(fullPrompt);
}

    public String evaluateStudentPerformance(String studentName, double score, int totalQ, String examName) {
        String fullPrompt = String.format(
            "Đóng vai giáo viên, nhận xét (tối đa 3 câu) cho học sinh %s thi %s đạt %.1f/%d. Động viên và khuyên ôn tập.",
            studentName, examName, score, totalQ
        );
        return callGeminiApi(fullPrompt);
    }

    private String callGeminiApi(String promptText) {
        try {
            Map<String, Object> requestMap = Map.of(
                "contents", List.of(Map.of("parts", List.of(Map.of("text", promptText))))
            );
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(GEMINI_URL + API_KEY))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(mapper.writeValueAsString(requestMap)))
                    .build();

            HttpResponse<String> response = httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString()).join();
            return mapper.readTree(response.body()).path("candidates").get(0)
                         .path("content").path("parts").get(0).path("text").asText();
        } catch (Exception e) {
            return "Hệ thống AI đang bận, vui lòng thử lại sau!";
        }
    }

    private List<Question> parseQuestions(String json) throws Exception {
        List<Question> list = new ArrayList<>();
        JsonNode arr = mapper.readTree(json);
        for (JsonNode node : arr) {
            Question q = new Question();
            q.setCategory(node.path("category").asText());
            q.setContent(node.path("content").asText());
            q.setOptionA(node.path("option_a").asText());
            q.setOptionB(node.path("option_b").asText());
            q.setOptionC(node.path("option_c").asText());
            q.setOptionD(node.path("option_d").asText());
            q.setCorrectAns(node.path("correct_ans").asText());
            q.setExplanation(node.path("explanation").asText());
            q.setDifficulty(node.path("difficulty").asText("Medium"));
            list.add(q);
        }
        return list;
    }
}