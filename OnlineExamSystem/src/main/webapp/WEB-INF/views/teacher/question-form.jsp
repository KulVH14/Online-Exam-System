<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${question.questionId == 0 ? 'Thêm câu hỏi mới' : 'Sửa câu hỏi'} - Exam Online System</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/contrib/auto-render.min.js"></script>

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: { extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } }, fontFamily: { roboto: ['Roboto', 'sans-serif'] } }
        }
    </script>
    <style> body { font-family: 'Roboto', sans-serif; } </style>
</head>
<body class="bg-theme-2 text-gray-800 h-screen flex overflow-hidden">

    <aside class="w-64 bg-white border-r border-gray-200 flex flex-col shrink-0 hidden md:flex">
        <div class="h-16 flex items-center px-6 border-b border-gray-200">
            <i class='bx bxs-graduation text-theme-1 text-3xl mr-2'></i>
            <span class="text-xl font-bold text-theme-1">Exam Online System</span>
        </div>
        <nav class="flex-1 overflow-y-auto py-4">
            <ul class="space-y-1 px-3">
                <li><a href="${pageContext.request.contextPath}/teacher/exams" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg"><i class='bx bx-file text-xl mr-3'></i><span class="font-medium">Quản lý Đề thi</span></a></li>
                <li><a href="${pageContext.request.contextPath}/teacher/questions" class="flex items-center px-3 py-2.5 bg-theme-1 text-white rounded-lg"><i class='bx bx-data text-xl mr-3'></i><span class="font-medium">Ngân hàng câu hỏi</span></a></li>
            </ul>
        </nav>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden">
        <header class="h-16 bg-white border-b border-gray-200 flex items-center justify-between px-6 shrink-0">
            <div class="flex items-center">
                <a href="${pageContext.request.contextPath}/teacher/questions" class="mr-4 text-gray-400 hover:text-theme-1"><i class='bx bx-arrow-back text-2xl'></i></a>
                <h1 class="text-lg font-bold text-gray-700">${question.questionId == 0 ? 'Thêm Câu Hỏi Mới' : 'Chỉnh Sửa Câu Hỏi'}</h1>
            </div>
        </header>

        <div class="flex-1 overflow-y-auto p-4 sm:p-6 lg:p-8">
            <div class="max-w-4xl mx-auto bg-white rounded-2xl shadow-sm border border-gray-200 p-6 sm:p-8">
                <c:set var="action" value="${question.questionId == 0 ? pageContext.request.contextPath.concat('/teacher/questions/add') : pageContext.request.contextPath.concat('/teacher/questions/edit/').concat(question.questionId)}"/>
                
                <form method="POST" action="${action}" class="space-y-6">
                    
                    <div class="grid grid-cols-1 md:grid-cols-12 gap-6">
                        <div class="md:col-span-6">
                            <label class="block text-sm font-medium text-gray-700 mb-1">Chủ đề / Phân loại</label>
                            <input type="text" name="category" value="${question.category}" placeholder="VD: Đạo hàm, Tích phân..." required 
                                   class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-sm font-medium text-gray-700 mb-1">Độ khó</label>
                            <select name="difficulty" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none bg-white">
                                <option value="Easy" ${question.difficulty == 'Easy' ? 'selected' : ''}>Dễ</option>
                                <option value="Medium" ${question.difficulty == 'Medium' ? 'selected' : ''}>Trung bình</option>
                                <option value="Hard" ${question.difficulty == 'Hard' ? 'selected' : ''}>Khó</option>
                            </select>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-sm font-bold text-green-600 mb-1">Đáp án đúng</label>
                            <select name="correctAns" class="w-full px-4 py-2 border border-green-300 rounded-lg focus:ring-2 focus:ring-green-500 outline-none bg-green-50 text-green-700 font-bold">
                                <c:forEach var="ans" items="${['A','B','C','D']}">
                                    <option value="${ans}" ${question.correctAns == ans ? 'selected' : ''}>Đáp án ${ans}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Nội dung câu hỏi <span class="text-xs text-gray-400 font-normal ml-2">(Hỗ trợ LaTeX: <code>$công_thức$</code>)</span></label>
                        <textarea name="content" rows="4" required placeholder="Nhập nội dung câu hỏi..."
                                  class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">${question.content}</textarea>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 bg-gray-50 p-4 rounded-xl border border-gray-100">
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1 flex items-center"><span class="w-6 h-6 rounded bg-gray-200 flex items-center justify-center mr-2 text-xs font-bold">A</span> Lựa chọn A</label>
                            <input type="text" name="optionA" value="${question.optionA}" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1 flex items-center"><span class="w-6 h-6 rounded bg-gray-200 flex items-center justify-center mr-2 text-xs font-bold">B</span> Lựa chọn B</label>
                            <input type="text" name="optionB" value="${question.optionB}" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1 flex items-center"><span class="w-6 h-6 rounded bg-gray-200 flex items-center justify-center mr-2 text-xs font-bold">C</span> Lựa chọn C</label>
                            <input type="text" name="optionC" value="${question.optionC}" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1 flex items-center"><span class="w-6 h-6 rounded bg-gray-200 flex items-center justify-center mr-2 text-xs font-bold">D</span> Lựa chọn D</label>
                            <input type="text" name="optionD" value="${question.optionD}" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">
                        </div>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Lời giải chi tiết <span class="text-xs text-gray-400 font-normal ml-2">(Tùy chọn)</span></label>
                        <textarea name="explanation" rows="2" placeholder="Giải thích vì sao chọn đáp án này..."
                                  class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">${question.explanation}</textarea>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">URL hình ảnh minh họa <span class="text-xs text-gray-400 font-normal ml-2">(Tùy chọn)</span></label>
                        <div class="relative">
                            <i class='bx bx-image absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 text-lg'></i>
                            <input type="text" name="imageUrl" value="${question.imageUrl}" placeholder="https://domain.com/image.png" 
                                   class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                        </div>
                    </div>

                    <div class="pt-4 flex justify-end gap-3 border-t border-gray-100">
                        <a href="${pageContext.request.contextPath}/teacher/questions" class="px-6 py-2 bg-gray-100 hover:bg-gray-200 text-gray-700 font-medium rounded-lg transition-colors">Hủy</a>
                        <button type="submit" class="px-8 py-2 bg-theme-1 hover:bg-blue-800 text-white font-medium rounded-lg shadow-sm transition-colors flex items-center">
                            <i class='bx bx-save mr-2'></i> Lưu Câu Hỏi
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </main>

    <script>
        // Render LaTeX thủ công (Preview) nếu cần khi gõ (có thể phát triển sau)
        document.addEventListener("DOMContentLoaded", function() {
            renderMathInElement(document.body, {
                delimiters: [
                    {left: '$$', right: '$$', display: true},
                    {left: '$', right: '$', display: false}
                ]
            });
        });
    </script>
</body>
</html>