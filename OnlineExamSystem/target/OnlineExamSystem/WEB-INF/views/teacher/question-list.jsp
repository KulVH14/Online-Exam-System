<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ngân hàng câu hỏi - Exam Online System</title>
    
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/contrib/auto-render.min.js"
            onload="renderMathInElement(document.body,{delimiters:[{left:'$',right:'$',display:false}]});">
    </script>

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        theme: { 1: '#1C3FAA', 2: '#F1F5F8', 3: '#2e51bb', 5: '#dee7ef' }
                    },
                    fontFamily: { roboto: ['Roboto', 'sans-serif'] }
                }
            }
        }
    </script>
    <style>
        body { font-family: 'Roboto', sans-serif; }
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: #f1f1f1; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }
        ::-webkit-scrollbar-thumb:hover { background: #94a3b8; }
        .katex { font-size: 1.1em !important; } /* Tăng chút size cho công thức dễ nhìn */
    </style>
</head>
<body class="bg-theme-2 text-gray-800 h-screen flex overflow-hidden">

    <aside class="w-64 bg-white border-r border-theme-5 flex flex-col shrink-0">
        <div class="h-16 flex items-center px-6 border-b border-theme-5">
            <i class='bx bxs-graduation text-theme-1 text-3xl mr-2'></i>
            <span class="text-xl font-bold text-theme-1">Exam Online System</span>
        </div>
        
        <nav class="flex-1 overflow-y-auto py-4">
            <ul class="space-y-1 px-3">
                <li>
                    <a href="${pageContext.request.contextPath}/teacher/exams" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg transition-colors">
                        <i class='bx bx-file text-xl mr-3'></i>
                        <span class="font-medium">Quản lý Đề thi</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/teacher/questions" class="flex items-center px-3 py-2.5 bg-theme-1 text-white rounded-lg shadow-sm">
                        <i class='bx bx-data text-xl mr-3'></i>
                        <span class="font-medium">Ngân hàng câu hỏi</span>
                    </a>
                </li>
                <li class="pt-4 mt-4 border-t border-theme-5">
                    <p class="px-3 text-xs font-semibold text-gray-400 uppercase tracking-wider mb-2">Công cụ AI</p>
                    <a href="${pageContext.request.contextPath}/teacher/ai" class="flex items-center px-3 py-2.5 text-transparent bg-clip-text bg-gradient-to-r from-blue-600 to-purple-600 hover:bg-gray-50 rounded-lg transition-colors font-bold">
                        <i class='bx bx-bot text-xl mr-3 text-blue-600'></i> Sinh câu hỏi AI
                    </a>
                </li>
            </ul>
        </nav>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden">
        
        <header class="h-16 bg-white border-b border-theme-5 flex items-center justify-between px-6 shrink-0 shadow-sm z-10">
            <h1 class="text-lg font-semibold text-gray-700">Ngân hàng Câu hỏi</h1>
            <div class="flex items-center gap-4">
                <div class="flex items-center gap-2">
                    <div class="w-8 h-8 rounded-full bg-theme-1 text-white flex items-center justify-center font-bold text-sm shadow-sm">
                        <i class='bx bx-user'></i>
                    </div>
                    <span class="text-sm font-medium text-gray-700">${currentUser.fullName}</span>
                </div>
                <a href="${pageContext.request.contextPath}/profile/change-password" class="flex items-center text-sm font-medium text-gray-600 hover:text-theme-1">
                    <i class='bx bx-lock-alt text-lg mr-1'></i> Đổi mật khẩu
                </a>
                <div class="w-px h-6 bg-gray-300"></div>
                <a href="${pageContext.request.contextPath}/logout" class="flex items-center text-sm font-medium text-red-600 hover:text-red-700 bg-red-50 hover:bg-red-100 px-3 py-1.5 rounded-lg transition-colors">
                    <i class='bx bx-log-out text-lg mr-1'></i> Đăng xuất
                </a>
            </div>
        </header>

        <div class="flex-1 overflow-y-auto p-4 sm:p-6 lg:p-8">
            
            <div class="flex flex-col lg:flex-row justify-between items-start lg:items-center gap-4 mb-6">
                <div class="flex items-center gap-3">
                    <div class="w-12 h-12 rounded-xl bg-indigo-100 text-indigo-600 flex items-center justify-center text-2xl shadow-inner">
                        <i class='bx bx-library'></i>
                    </div>
                    <div>
                        <h2 class="text-xl font-bold text-gray-800">
                            <c:choose>
                                <c:when test="${not empty selectedCategory}">${selectedCategory}</c:when>
                                <c:otherwise>Tất cả câu hỏi</c:otherwise>
                            </c:choose>
                        </h2>
                        <p class="text-sm text-gray-500 font-medium">Tổng cộng <span class="text-theme-1 font-bold">${questions.size()}</span> câu trong kho</p>
                    </div>
                </div>
                
                <div class="flex flex-wrap items-center gap-3">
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

                    <div class="w-px h-6 bg-gray-300 hidden sm:block"></div>

                    <a href="${pageContext.request.contextPath}/teacher/import" class="flex items-center px-4 py-2 bg-white border border-gray-300 hover:bg-gray-50 text-gray-700 text-sm font-medium rounded-lg shadow-sm transition-colors">
                        <i class='bx bxs-file-doc text-blue-600 mr-1.5 text-lg'></i> Import Word
                    </a>
                    <a href="${pageContext.request.contextPath}/teacher/questions/add" class="flex items-center px-4 py-2 bg-theme-1 hover:bg-theme-3 text-white text-sm font-medium rounded-lg shadow-sm transition-colors">
                        <i class='bx bx-plus mr-1.5 text-lg'></i> Thêm thủ công
                    </a>
                </div>
            </div>

            <div class="bg-white rounded-2xl shadow-sm border border-theme-5 overflow-hidden">
                <c:choose>
                    <c:when test="${empty questions}">
                        <div class="text-center py-20">
                            <div class="inline-flex items-center justify-center w-24 h-24 rounded-full bg-gray-50 mb-4 border border-gray-100">
                                <i class='bx bx-layer text-gray-300 text-5xl'></i>
                            </div>
                            <h3 class="text-lg font-bold text-gray-800 mb-2">Chưa có dữ liệu</h3>
                            <p class="text-gray-500 mb-6 text-sm">Không tìm thấy câu hỏi nào trong kho. Hãy thêm mới hoặc thay đổi bộ lọc.</p>
                            <div class="flex justify-center gap-3">
                                <a href="${pageContext.request.contextPath}/teacher/ai" class="px-5 py-2.5 bg-gradient-to-r from-blue-600 to-purple-600 hover:from-blue-700 hover:to-purple-700 text-white text-sm font-bold rounded-xl shadow-md transition-transform transform hover:-translate-y-0.5">
                                    <i class='bx bx-bot mr-1.5'></i> Trợ lý AI Sinh Đề
                                </a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="overflow-x-auto">
                            <table class="w-full text-left border-collapse">
                                <thead>
                                    <tr class="bg-gray-50 border-b border-theme-5 text-xs uppercase tracking-wider text-gray-500 font-bold">
                                        <th class="px-6 py-4 w-16 text-center">#</th>
                                        <th class="px-4 py-4 w-48">Chủ đề</th>
                                        <th class="px-4 py-4">Nội dung câu hỏi</th>
                                        <th class="px-4 py-4 text-center w-24">Đáp án</th>
                                        <th class="px-4 py-4 text-center w-32">Độ khó</th>
                                        <th class="px-6 py-4 text-right w-32">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody class="divide-y divide-theme-5">
                                    <c:forEach var="q" items="${questions}" varStatus="st">
                                        <tr class="hover:bg-blue-50/30 transition-colors group">
                                            <td class="px-6 py-4 text-center font-mono font-medium text-gray-400 text-sm">${st.index + 1}</td>
                                            <td class="px-4 py-4">
                                                <span class="inline-flex items-center px-2.5 py-1 rounded-md bg-blue-50 text-blue-700 text-xs font-semibold border border-blue-100 truncate max-w-[160px]" title="${q.category}">
                                                    <i class='bx bx-folder mr-1 text-blue-400'></i> ${q.category}
                                                </span>
                                            </td>
                                            <td class="px-4 py-4">
                                                <div class="text-sm text-gray-800 font-medium line-clamp-2 max-w-xl group-hover:text-theme-1 transition-colors" title="Nội dung đầy đủ hiển thị trong trang sửa">
                                                    ${q.content}
                                                </div>
                                            </td>
                                            <td class="px-4 py-4 text-center">
                                                <span class="inline-flex items-center justify-center w-8 h-8 rounded-full bg-green-50 text-green-700 text-xs font-black border border-green-200 shadow-sm">
                                                    ${q.correctAns}
                                                </span>
                                            </td>
                                            <td class="px-4 py-4 text-center">
                                                <c:choose>
                                                    <c:when test="${q.difficulty == 'Easy'}">
                                                        <span class="px-2.5 py-1 bg-emerald-50 text-emerald-600 rounded-md text-xs font-bold border border-emerald-100">Dễ</span>
                                                    </c:when>
                                                    <c:when test="${q.difficulty == 'Hard'}">
                                                        <span class="px-2.5 py-1 bg-red-50 text-red-600 rounded-md text-xs font-bold border border-red-100">Khó</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="px-2.5 py-1 bg-amber-50 text-amber-600 rounded-md text-xs font-bold border border-amber-100">Trung bình</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="px-6 py-4 text-right">
                                                <div class="flex items-center justify-end gap-1.5 opacity-70 group-hover:opacity-100 transition-opacity">
                                                    <a href="${pageContext.request.contextPath}/teacher/questions/edit/${q.questionId}" 
                                                       class="w-8 h-8 flex items-center justify-center text-blue-600 hover:bg-blue-100 hover:text-blue-800 rounded-lg transition-colors" title="Chỉnh sửa">
                                                        <i class='bx bx-edit text-lg'></i>
                                                    </a>
                                                    <a href="${pageContext.request.contextPath}/teacher/questions/delete/${q.questionId}" 
                                                       onclick="return confirm('Bạn có chắc chắn muốn xóa câu hỏi này khỏi hệ thống? Hành động này không thể hoàn tác!')"
                                                       class="w-8 h-8 flex items-center justify-center text-red-500 hover:bg-red-50 hover:text-red-700 rounded-lg transition-colors" title="Xóa">
                                                        <i class='bx bx-trash text-lg'></i>
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="mt-8 mb-4 text-center text-xs font-medium text-gray-400">
                Exam Online System &copy; 2026 - Made with <i class='bx bxs-heart text-red-400'></i> by KulVH
            </div>
        </div>
    </main>

</body>
</html>