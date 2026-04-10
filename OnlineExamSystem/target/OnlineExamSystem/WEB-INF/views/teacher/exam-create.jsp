<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tạo Đề thi mới - Exam Online System</title>
    
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/contrib/auto-render.min.js"
            onload="renderMathInElement(document.body,{delimiters:[{left:'$',right:'$',display:false}]});"></script>

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8', 5: '#dee7ef' } } },
                fontFamily: { roboto: ['Roboto', 'sans-serif'] }
            }
        }
    </script>
    <style>
        body { font-family: 'Roboto', sans-serif; }
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: #f1f1f1; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }
        .toggle-checkbox:checked + .toggle-label { background-color: #1C3FAA; }
    </style>
</head>
<body class="bg-theme-2 text-gray-800 h-screen flex overflow-hidden">

    <aside class="w-64 bg-white border-r border-theme-5 flex flex-col shrink-0 hidden md:flex">
        <div class="h-16 flex items-center px-6 border-b border-theme-5">
            <i class='bx bxs-graduation text-theme-1 text-3xl mr-2'></i>
            <span class="text-xl font-bold text-theme-1">Exam Online System</span>
        </div>
        <nav class="flex-1 overflow-y-auto py-4">
            <ul class="space-y-1 px-3">
                <li><a href="${pageContext.request.contextPath}/teacher/exams" class="flex items-center px-3 py-2.5 bg-theme-1 text-white rounded-lg"><i class='bx bx-file text-xl mr-3'></i><span class="font-medium">Quản lý Đề thi</span></a></li>
                <li><a href="${pageContext.request.contextPath}/teacher/questions" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg transition-colors"><i class='bx bx-data text-xl mr-3'></i><span class="font-medium">Ngân hàng câu hỏi</span></a></li>
            </ul>
        </nav>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden">
        <header class="h-16 bg-white border-b border-theme-5 flex items-center justify-between px-6 shrink-0">
            <div class="flex items-center">
                <a href="${pageContext.request.contextPath}/teacher/exams" class="mr-4 text-gray-400 hover:text-theme-1 transition-colors"><i class='bx bx-arrow-back text-2xl'></i></a>
                <h1 class="text-lg font-bold text-gray-700">Tạo Đề thi mới</h1>
            </div>
            <div class="flex items-center gap-4">
                <a href="${pageContext.request.contextPath}/profile/change-password" class="flex items-center text-sm font-medium text-gray-600 hover:text-theme-1">
                    <i class='bx bx-lock-alt text-lg mr-1'></i> Đổi mật khẩu
                </a>
                <div class="h-6 w-px bg-gray-300"></div>
                <a href="${pageContext.request.contextPath}/logout" class="text-sm font-medium text-red-600 hover:text-red-700">
                    <i class='bx bx-log-out text-lg mr-1'></i> Đăng xuất
                </a>
            </div>
        </header>

        <div class="flex-1 overflow-y-auto p-4 sm:p-6 lg:p-8 pb-32">
            <c:if test="${not empty error}">
                <div class="max-w-4xl mx-auto mb-4 bg-red-50 border-l-4 border-red-500 text-red-700 p-4 rounded shadow-sm">
                    <p class="font-bold flex items-center"><i class='bx bx-error-circle mr-2 text-xl'></i> Đã xảy ra lỗi!</p>
                    <p class="text-sm mt-1">${error}</p>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/teacher/exams/create" method="POST" class="max-w-4xl mx-auto space-y-6">
                
                <div class="bg-white rounded-xl shadow-sm border border-theme-5 p-6">
                    <h2 class="text-base font-bold text-theme-1 mb-4 flex items-center"><i class='bx bx-edit mr-2 text-xl'></i> Thông tin chung</h2>
                    
                    <div class="space-y-4">
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">Tên đề thi <span class="text-red-500">*</span></label>
                            <input type="text" name="examName" placeholder="VD: Khảo sát chất lượng Lần 1" required class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none transition-all">
                        </div>
                        
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Mã lớp <span class="text-red-500">*</span></label>
                                <input type="number" name="classId" placeholder="VD: 1" required class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Thời gian (Phút) <span class="text-red-500">*</span></label>
                                <input type="number" name="durationMin" value="45" required min="5" class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none">
                            </div>
                        </div>
                    </div>
                </div>

                <div class="bg-white rounded-xl shadow-sm border border-theme-5 p-6">
                    <h2 class="text-base font-bold text-theme-1 mb-4 flex items-center"><i class='bx bx-cog mr-2 text-xl'></i> Cấu hình quyền</h2>
                    <div class="space-y-3">
                        <div class="flex items-center h-[42px]">
                            <label class="flex items-center cursor-pointer">
                                <div class="relative">
                                    <input type="checkbox" name="allowMultiple" value="true" class="sr-only toggle-switch">
                                    <div class="block w-10 h-6 rounded-full transition-colors border border-gray-300 bg-gray-200 toggle-bg"></div>
                                    <div class="dot absolute left-1 top-1 bg-white w-4 h-4 rounded-full transition transform"></div>
                                </div>
                                <div class="ml-3 text-sm font-medium text-gray-700">Cho phép học sinh làm lại nhiều lần</div>
                            </label>
                        </div>
                        
                        <div class="flex items-center h-[42px]">
                            <label class="flex items-center cursor-pointer">
                                <div class="relative">
                                    <input type="checkbox" name="publishScore" value="true" class="sr-only toggle-switch" checked>
                                    <div class="block w-10 h-6 rounded-full transition-colors border border-gray-300 bg-theme-1 toggle-bg"></div>
                                    <div class="dot absolute left-1 top-1 bg-white w-4 h-4 rounded-full transition transform translate-x-4"></div>
                                </div>
                                <div class="ml-3 text-sm font-medium text-gray-700">Công bố điểm cho học sinh sau khi nộp</div>
                            </label>
                        </div>

                        <div class="flex items-center h-[42px]">
                            <label class="flex items-center cursor-pointer">
                                <div class="relative">
                                    <input type="checkbox" name="allowReview" value="true" class="sr-only toggle-switch" checked>
                                    <div class="block w-10 h-6 rounded-full transition-colors border border-gray-300 bg-theme-1 toggle-bg"></div>
                                    <div class="dot absolute left-1 top-1 bg-white w-4 h-4 rounded-full transition transform translate-x-4"></div>
                                </div>
                                <div class="ml-3 text-sm font-medium text-gray-700">Cho phép học sinh xem lại bài làm và hỏi AI</div>
                            </label>
                        </div>
                    </div>
                </div>

                <div class="bg-white rounded-xl shadow-sm border border-theme-5 p-6">
                    <div class="flex justify-between items-center mb-4">
                        <h2 class="text-base font-bold text-theme-1 flex items-center"><i class='bx bx-list-check mr-2 text-xl'></i> Chọn câu hỏi vào đề</h2>
                        <form action="${pageContext.request.contextPath}/teacher/questions" method="GET" class="flex items-center m-0">
                        <div class="relative">
                            <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                <i class='bx bx-filter-alt text-gray-400'></i>
                            </div>
                            <select name="category" onchange="this.form.submit()" class="pl-9 pr-10 py-2 border border-gray-300 hover:border-theme-1 rounded-lg focus:ring-2 focus:ring-theme-1 text-sm bg-white cursor-pointer outline-none appearance-none transition-colors shadow-sm font-medium text-gray-700 min-w-[180px]">
                                <option value="">-- Tất cả chủ đề --</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat}" ${selectedCategory == cat ? 'selected' : ''}>${cat}</option>
                                </c:forEach>
                            </select>
                            <div class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
                                <i class='bx bx-chevron-down text-gray-500 text-lg'></i>
                            </div>
                        </div>
                    </form>
                        <span class="text-sm text-gray-500 font-medium bg-gray-100 px-3 py-1 rounded">Kho có: ${allQuestions.size()} câu</span>
                    </div>
                    
                    <div class="max-h-96 overflow-y-auto border border-gray-200 rounded-lg divide-y divide-gray-100">
                        <c:choose>
                            <c:when test="${empty allQuestions}">
                                <div class="p-8 text-center text-gray-500">
                                    <i class='bx bx-box text-4xl mb-2 text-gray-300'></i>
                                    <p>Ngân hàng câu hỏi đang trống.</p>
                                    <a href="${pageContext.request.contextPath}/teacher/questions/add" class="text-theme-1 hover:underline mt-2 inline-block">Thêm câu hỏi mới</a>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="q" items="${allQuestions}">
                                    <label class="flex items-start p-4 hover:bg-blue-50/50 cursor-pointer transition-colors group">
                                        <input type="checkbox" name="questionIds" value="${q.questionId}" class="mt-1 w-5 h-5 text-theme-1 rounded border-gray-300 focus:ring-theme-1 cursor-pointer">
                                        <div class="ml-4 flex-1">
                                            <div class="text-sm text-gray-800 font-medium mb-1">${q.content}</div>
                                            <div class="flex items-center gap-2">
                                                <span class="text-xs bg-gray-100 text-gray-600 px-2 py-0.5 rounded border border-gray-200">${q.category}</span>
                                                <span class="text-xs ${q.difficulty == 'Hard' ? 'bg-red-50 text-red-600 border-red-100' : (q.difficulty == 'Easy' ? 'bg-green-50 text-green-600 border-green-100' : 'bg-yellow-50 text-yellow-600 border-yellow-100')} px-2 py-0.5 rounded border font-medium">Độ khó: ${q.difficulty}</span>
                                                <span class="text-xs font-bold text-gray-500 ml-2">Đáp án: ${q.correctAns}</span>
                                            </div>
                                        </div>
                                    </label>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <div class="fixed bottom-0 left-0 md:left-64 right-0 bg-white border-t border-gray-200 p-4 flex justify-end gap-3 shadow-[0_-4px_6px_-1px_rgba(0,0,0,0.05)] z-20">
                    <a href="${pageContext.request.contextPath}/teacher/exams" class="flex items-center px-6 py-2.5 bg-gray-100 hover:bg-gray-200 text-gray-700 font-medium rounded-lg transition-colors">
                        Hủy
                    </a>
                    <button type="submit" class="flex items-center px-6 py-2.5 bg-theme-1 hover:bg-blue-800 text-white font-medium rounded-lg shadow-sm transition-colors">
                        <i class='bx bx-check-circle mr-2'></i> Khởi tạo Đề thi
                    </button>
                </div>
            </form>
        </div>
    </main>

    <script>
        document.querySelectorAll('.toggle-switch').forEach(checkbox => {
            checkbox.addEventListener('change', function() {
                const dot = this.parentElement.querySelector('.dot');
                const bg = this.parentElement.querySelector('.toggle-bg');
                if (this.checked) {
                    dot.classList.add('translate-x-4');
                    bg.classList.remove('bg-gray-200');
                    bg.classList.add('bg-theme-1');
                } else {
                    dot.classList.remove('translate-x-4');
                    bg.classList.remove('bg-theme-1');
                    bg.classList.add('bg-gray-200');
                }
            });
        });
    </script>
</body>
</html>