<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Duyệt câu hỏi AI - Exam Online System</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/contrib/auto-render.min.js"
            onload="renderMathInElement(document.body,{delimiters:[{left:'$',right:'$',display:false}]});"></script>

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { theme: { extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } }, fontFamily: { roboto: ['Roboto', 'sans-serif'] } } }
    </script>
    <style>body { font-family: 'Roboto', sans-serif; background: #F1F5F8; }</style>
</head>
<body class="flex flex-col h-screen overflow-hidden">

    <header class="h-16 bg-white border-b border-gray-200 flex items-center justify-between px-6 shrink-0 shadow-sm z-10">
        <div class="flex items-center text-theme-1 font-bold text-lg">
            <i class='bx bx-check-shield text-2xl mr-2 text-green-600'></i> Duyệt câu hỏi từ AI
        </div>
        <a href="${pageContext.request.contextPath}/teacher/ai" class="text-sm font-medium text-gray-500 hover:text-gray-800">
            <i class='bx bx-x text-2xl'></i>
        </a>
    </header>

    <main class="flex-1 overflow-y-auto p-4 sm:p-6 pb-32">
        <div class="max-w-5xl mx-auto">
            
            <div class="bg-indigo-50 border border-indigo-100 rounded-xl p-4 mb-6 flex items-start">
                <i class='bx bx-info-circle text-indigo-600 text-xl mr-3 mt-0.5'></i>
                <div>
                    <p class="text-sm text-indigo-900"><strong>Prompt của bạn:</strong> "${prompt}"</p>
                    <p class="text-sm text-indigo-700 mt-1">Gemini đã tạo thành công <strong>${questions.size()}</strong> câu hỏi. Hãy tích chọn những câu bạn ưng ý và lưu vào ngân hàng.</p>
                </div>
            </div>

            <form method="POST" action="${pageContext.request.contextPath}/teacher/ai/save-selected">
                <div class="space-y-6">
                    <c:forEach var="q" items="${questions}" varStatus="st">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-200 overflow-hidden group">
                        <div class="bg-gray-50 border-b border-gray-100 px-5 py-3 flex justify-between items-center">
                            <label class="flex items-center cursor-pointer">
                                <input type="checkbox" name="selectedIndexes" value="${st.index}" checked 
                                       class="w-5 h-5 text-purple-600 rounded border-gray-300 focus:ring-purple-500 cursor-pointer">
                                <span class="ml-3 font-bold text-gray-700">Câu ${st.index + 1}</span>
                            </label>
                            <div class="flex gap-2">
                                <span class="px-2 py-1 bg-blue-50 text-blue-600 text-xs font-medium rounded border border-blue-100">${q.category}</span>
                                <span class="px-2 py-1 bg-gray-100 text-gray-600 text-xs font-medium rounded border border-gray-200">${q.difficulty}</span>
                            </div>
                        </div>

                        <div class="p-5">
                            <p class="text-gray-800 font-medium mb-4">${q.content}</p>
                            
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-3 mb-4">
                                <div class="p-3 border border-gray-100 rounded-lg bg-gray-50 text-sm"><span class="font-bold mr-2 text-gray-500">A.</span> ${q.optionA}</div>
                                <div class="p-3 border border-gray-100 rounded-lg bg-gray-50 text-sm"><span class="font-bold mr-2 text-gray-500">B.</span> ${q.optionB}</div>
                                <div class="p-3 border border-gray-100 rounded-lg bg-gray-50 text-sm"><span class="font-bold mr-2 text-gray-500">C.</span> ${q.optionC}</div>
                                <div class="p-3 border border-gray-100 rounded-lg bg-gray-50 text-sm"><span class="font-bold mr-2 text-gray-500">D.</span> ${q.optionD}</div>
                            </div>

                            <div class="bg-green-50/50 border border-green-100 rounded-lg p-3 flex flex-col md:flex-row gap-3 md:items-start text-sm">
                                <span class="inline-flex items-center px-2.5 py-1 rounded bg-green-100 text-green-800 font-bold shrink-0">
                                    <i class='bx bx-check-circle mr-1'></i> Đáp án: ${q.correctAns}
                                </span>
                                <p class="text-gray-600"><span class="font-semibold">Giải thích:</span> ${q.explanation}</p>
                            </div>
                        </div>
                    </div>
                    </c:forEach>
                </div>

                <div class="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 p-4 flex justify-center shadow-[0_-4px_10px_rgba(0,0,0,0.05)] z-20">
                    <div class="flex gap-4 w-full max-w-2xl">
                        <a href="${pageContext.request.contextPath}/teacher/ai" class="w-1/3 py-3 text-center bg-gray-100 hover:bg-gray-200 text-gray-700 font-bold rounded-xl transition-colors">Sinh lại</a>
                        <button type="submit" class="w-2/3 py-3 bg-gradient-to-r from-blue-600 to-purple-600 hover:from-blue-700 hover:to-purple-700 text-white font-bold rounded-xl shadow-md transition-colors flex items-center justify-center">
                            <i class='bx bx-save mr-2 text-xl'></i> Lưu vào Ngân hàng
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </main>
</body>
</html>