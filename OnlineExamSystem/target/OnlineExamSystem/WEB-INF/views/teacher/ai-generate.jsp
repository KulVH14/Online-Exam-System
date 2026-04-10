<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Generate - Exam Online System</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: { extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } }, fontFamily: { roboto: ['Roboto', 'sans-serif'] } }
        }
    </script>
    <style>body { font-family: 'Roboto', sans-serif; }</style>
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
                <li><a href="${pageContext.request.contextPath}/teacher/questions" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg"><i class='bx bx-data text-xl mr-3'></i><span class="font-medium">Ngân hàng câu hỏi</span></a></li>
                <li class="pt-4 mt-4 border-t border-gray-200">
                    <p class="px-3 text-xs font-semibold text-gray-400 uppercase mb-2">Công cụ AI</p>
                    <a href="#" class="flex items-center px-3 py-2.5 bg-gradient-to-r from-blue-600 to-purple-600 text-white rounded-lg shadow-md font-medium">
                        <i class='bx bx-bot text-xl mr-3'></i> Sinh câu hỏi AI
                    </a>
                </li>
            </ul>
        </nav>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden">
        <header class="h-16 bg-white border-b border-gray-200 flex items-center px-6 shrink-0">
            <a href="${pageContext.request.contextPath}/teacher/questions" class="mr-4 text-gray-400 hover:text-theme-1 transition-colors"><i class='bx bx-arrow-back text-2xl'></i></a>
            <h1 class="text-lg font-bold text-gray-700">Trợ lý Sinh Đề AI (Gemini)</h1>
        </header>

        <div class="flex-1 overflow-y-auto p-6 flex justify-center pt-8">
            <div class="w-full max-w-3xl">
                <div class="bg-gradient-to-r from-blue-600 via-indigo-600 to-purple-600 rounded-3xl p-8 text-white mb-8 shadow-lg relative overflow-hidden">
                    <div class="relative z-10">
                        <h2 class="text-3xl font-bold mb-2 flex items-center"><i class='bx bx-sparkles mr-2'></i> Trợ lý ảo Gemini</h2>
                        <p class="text-blue-100 text-sm max-w-lg">Nhập yêu cầu của bạn, hệ thống AI sẽ tự động phân tích và sinh ra các câu hỏi trắc nghiệm chất lượng cao kèm lời giải chi tiết.</p>
                    </div>
                    <i class='bx bx-bot absolute -right-6 -bottom-10 text-[150px] text-white opacity-20 transform -rotate-12'></i>
                </div>

                <div class="bg-white rounded-2xl shadow-sm border border-gray-200 p-8">
                    <form method="POST" action="${pageContext.request.contextPath}/teacher/ai/generate" id="aiForm">
                        <label class="block text-base font-bold text-gray-800 mb-3">Nhập yêu cầu sinh câu hỏi (Prompt)</label>
                        <textarea name="prompt" rows="5" required 
                                  placeholder="VD: Tạo 5 câu trắc nghiệm về Đạo hàm lớp 12, độ khó trung bình, có sử dụng công thức LaTeX $...$"
                                  class="w-full px-5 py-4 border border-gray-300 rounded-xl focus:ring-2 focus:ring-purple-500 focus:border-purple-500 outline-none transition-all text-gray-700 bg-gray-50"></textarea>
                        
                        <div class="mt-4 flex flex-wrap gap-2">
                            <span class="text-xs font-semibold text-gray-500 py-1.5 uppercase">Gợi ý:</span>
                            <button type="button" onclick="document.querySelector('textarea').value = this.innerText" class="px-3 py-1.5 bg-purple-50 hover:bg-purple-100 text-purple-700 text-xs font-medium rounded-full border border-purple-200 transition-colors">Tạo 5 câu trắc nghiệm Lịch sử lớp 12, dễ</button>
                            <button type="button" onclick="document.querySelector('textarea').value = this.innerText" class="px-3 py-1.5 bg-blue-50 hover:bg-blue-100 text-blue-700 text-xs font-medium rounded-full border border-blue-200 transition-colors">Tạo 3 câu hỏi Tích phân khó, dùng LaTeX, có giải thích</button>
                        </div>

                        <button type="submit" id="generateBtn" class="mt-8 w-full py-3.5 px-4 bg-gradient-to-r from-blue-600 to-purple-600 hover:from-blue-700 hover:to-purple-700 text-white font-bold text-lg rounded-xl shadow-md transition-transform transform hover:-translate-y-0.5 flex items-center justify-center">
                            <i class='bx bx-rocket mr-2 text-xl'></i> Bắt đầu Sinh câu hỏi
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </main>

    <script>
        // Hiệu ứng loading khi bấm submit
        document.getElementById('aiForm').addEventListener('submit', function() {
            const btn = document.getElementById('generateBtn');
            btn.innerHTML = `<i class='bx bx-loader-alt bx-spin mr-2 text-xl'></i> AI đang suy nghĩ...`;
            btn.classList.add('opacity-80', 'cursor-not-allowed');
        });
    </script>
</body>
</html>