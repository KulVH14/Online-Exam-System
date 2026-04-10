package com.prj301.model;

public class Question {
    private int questionId;
    private int teacherId;
    private String category;
    private String content;       // có thể chứa LaTeX $...$
    private String optionA;
    private String optionB;
    private String optionC;
    private String optionD;
    private String correctAns;    // "A", "B", "C", "D"
    private String explanation;
    private String difficulty;    // "Easy", "Medium", "Hard"
    private String imageUrl;

    public Question() {}

    // --- Getters & Setters ---
    public int getQuestionId() { return questionId; }
    public void setQuestionId(int questionId) { this.questionId = questionId; }

    public int getTeacherId() { return teacherId; }
    public void setTeacherId(int teacherId) { this.teacherId = teacherId; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getOptionA() { return optionA; }
    public void setOptionA(String optionA) { this.optionA = optionA; }

    public String getOptionB() { return optionB; }
    public void setOptionB(String optionB) { this.optionB = optionB; }

    public String getOptionC() { return optionC; }
    public void setOptionC(String optionC) { this.optionC = optionC; }

    public String getOptionD() { return optionD; }
    public void setOptionD(String optionD) { this.optionD = optionD; }

    public String getCorrectAns() { return correctAns; }
    public void setCorrectAns(String correctAns) { this.correctAns = correctAns; }

    public String getExplanation() { return explanation; }
    public void setExplanation(String explanation) { this.explanation = explanation; }

    public String getDifficulty() { return difficulty; }
    public void setDifficulty(String difficulty) { this.difficulty = difficulty; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}
