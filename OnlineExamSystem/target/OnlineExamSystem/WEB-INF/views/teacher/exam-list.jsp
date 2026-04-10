<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Đề thi - Hệ thống</title>
    
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    
    <script src="https://cdn.tailwindcss.com"></script>
    
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        theme: {
                            1: '#1C3FAA', /* Primary Blue */
                            2: '#F1F5F8', /* Light Gray Background */
                            3: '#2e51bb', /* Hover Blue */
                            5: '#dee7ef', /* Border color */
                        }
                    },
                    fontFamily: {
                        roboto: ['Roboto', 'sans-serif']
                    }
                }
            }
        }
    </script>
    <style>
        body { font-family: 'Roboto', sans-serif; }
        /* Tùy chỉnh thanh cuộn */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: #f1f1f1; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }
        ::-webkit-scrollbar-thumb:hover { background: #94a3b8; }
    </style>
</head>
<body class="bg-theme-2 text-gray-800 h-screen flex overflow-hidden">

    <aside class="w-64 bg-white border-r border-theme-5 flex flex-col transition-all duration-300">
        <div class="h-16 flex items-center px-6 border-b border-theme-5">
            <i class='bx bxs-graduation text-theme-1 text-3xl mr-2'></i>
            <span class="text-xl font-bold text-theme-1">Exam Online System</span>
        </div>
        
        <nav class="flex-1 overflow-y-auto py-4">
            <ul class="space-y-1 px-3">
                <li>
                    <a href="${pageContext.request.contextPath}/teacher/exams" class="flex items-center px-3 py-2.5 bg-theme-1 text-white rounded-lg">
                        <i class='bx bx-file text-xl mr-3'></i>
                        <span class="font-medium">Quản lý Đề thi</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/teacher/questions" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg transition-colors">
                        <i class='bx bx-data text-xl mr-3'></i>
                        <span class="font-medium">Ngân hàng câu hỏi</span>
                    </a>
                </li>
                <li class="pt-4 mt-4 border-t border-theme-5">
                    <p class="px-3 text-xs font-semibold text-gray-400 uppercase tracking-wider mb-2">Công cụ AI</p>
                    <a href="${pageContext.request.contextPath}/teacher/ai" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg transition-colors">
                        <i class='bx bx-bot text-xl mr-3'></i>
                        <span class="font-medium">Sinh đề bằng Gemini</span>
                    </a>
                </li>
            </ul>
        </nav>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden">
        
        <header class="h-16 bg-white border-b border-theme-5 flex items-center justify-between px-6 shrink-0">
            <h1 class="text-lg font-semibold text-gray-700">Danh sách Đề thi</h1>
            
            <div class="flex items-center gap-4">
                <a href="${pageContext.request.contextPath}/teacher/import" class="flex items-center text-sm font-medium text-gray-600 hover:text-theme-1">
                    <i class='bx bx-import text-lg mr-1'></i> Import Word
                </a>
                <a href="${pageContext.request.contextPath}/profile/change-password" class="flex items-center text-sm font-medium text-gray-600 hover:text-theme-1">
                    <i class='bx bx-lock-alt text-lg mr-1'></i> Đổi mật khẩu
                </a>
                <div class="h-6 w-px bg-gray-300"></div>
                <a href="${pageContext.request.contextPath}/logout" class="flex items-center text-sm font-medium text-red-600 hover:text-red-700">
                    <i class='bx bx-log-out text-lg mr-1'></i> Đăng xuất
                </a>
            </div>
        </header>

        <div class="flex-1 overflow-y-auto p-6">
            
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-6">
                <div class="relative w-full sm:w-80">
                    <i class='bx bx-search absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 text-lg'></i>
                    <input type="text" placeholder="Tìm kiếm đề thi..." class="w-full pl-10 pr-4 py-2 border border-theme-5 rounded-lg focus:outline-none focus:ring-2 focus:ring-theme-1 focus:border-transparent text-sm">
                </div>
                
                <a href="${pageContext.request.contextPath}/teacher/exams/create" class="flex items-center px-4 py-2 bg-theme-1 hover:bg-theme-3 text-white text-sm font-medium rounded-lg shadow-sm transition-colors whitespace-nowrap">
                    <i class='bx bx-plus mr-1.5 text-lg'></i> Tạo đề thi mới
                </a>
            </div>

            <div class="bg-white rounded-xl shadow-sm border border-theme-5 overflow-hidden">
                <c:choose>
                    <c:when test="${empty exams}">
                        <div class="text-center py-16">
                            <i class='bx bx-folder-open text-gray-300 text-6xl mb-4'></i>
                            <h3 class="text-lg font-medium text-gray-900 mb-1">Chưa có đề thi nào</h3>
                            <p class="text-gray-500 mb-4 text-sm">Bạn chưa tạo bài kiểm tra nào trên hệ thống.</p>
                            <a href="${pageContext.request.contextPath}/teacher/exams/create" class="inline-flex items-center px-4 py-2 bg-theme-1 text-white text-sm font-medium rounded-lg">
                                Tạo đề thi đầu tiên
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="overflow-x-auto">
                            <table class="w-full text-left border-collapse">
                                <thead>
                                    <tr class="bg-gray-50 border-b border-theme-5 text-xs uppercase tracking-wider text-gray-500">
                                        <th class="px-6 py-4 font-medium">Đề thi</th>
                                        <th class="px-6 py-4 font-medium">Mã lớp</th>
                                        <th class="px-6 py-4 font-medium">Thời gian</th>
                                        <th class="px-6 py-4 font-medium">Trạng thái</th>
                                        <th class="px-6 py-4 font-medium text-right">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody class="divide-y divide-theme-5">
                                    <c:forEach var="exam" items="${exams}">
                                        <tr class="hover:bg-gray-50/50 transition-colors group">
                                            <td class="px-6 py-4">
                                                <div class="flex items-center">
                                                    <div class="w-10 h-10 rounded-lg bg-blue-50 flex items-center justify-center text-theme-1 mr-3 shrink-0">
                                                        <i class='bx bx-file text-xl'></i>
                                                    </div>
                                                    <div>
                                                        <div class="font-medium text-gray-900 text-sm">${exam.examName}</div>
                                                        <div class="text-xs text-gray-500 mt-0.5">ID: #${exam.examId}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="px-6 py-4">
                                                <span class="inline-flex items-center px-2.5 py-1 rounded-md text-xs font-medium bg-gray-100 text-gray-800 border border-gray-200">
                                                    Lớp ${exam.classId}
                                                </span>
                                            </td>
                                            <td class="px-6 py-4 text-sm text-gray-600">
                                                <i class='bx bx-time-five mr-1 text-gray-400'></i>${exam.durationMin} phút
                                            </td>
                                            <td class="px-6 py-4">
                                                <c:choose>
                                                    <c:when test="${exam.active}">
                                                        <span class="inline-flex items-center px-2.5 py-1 rounded-md text-xs font-medium bg-green-50 text-green-700 border border-green-200">
                                                            <span class="w-1.5 h-1.5 rounded-full bg-green-500 mr-1.5"></span>
                                                            Đang mở
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="inline-flex items-center px-2.5 py-1 rounded-md text-xs font-medium bg-gray-50 text-gray-600 border border-gray-200">
                                                            <span class="w-1.5 h-1.5 rounded-full bg-gray-400 mr-1.5"></span>
                                                            Đã đóng
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="px-6 py-4 text-right">
                                                <div class="flex items-center justify-end gap-2">
                                                    <a href="${pageContext.request.contextPath}/teacher/exams/results/${exam.examId}" 
                                                       class="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition-colors tooltip relative group" title="Xem kết quả">
                                                        <i class='bx bx-bar-chart-alt-2 text-lg'></i>
                                                    </a>
                                                    
                                                    <a href="${pageContext.request.contextPath}/teacher/exams/edit/${exam.examId}" 
                                                       class="p-2 text-yellow-600 hover:bg-yellow-50 rounded-lg transition-colors tooltip relative group" title="Chỉnh sửa">
                                                        <i class='bx bx-edit text-lg'></i>
                                                    </a>

                                                    <a href="${pageContext.request.contextPath}/teacher/exams/export-preview/${exam.examId}" 
   class="p-2 text-red-500 hover:bg-red-50 rounded-lg transition-colors tooltip relative group" title="Xuất PDF">
    <i class='bx bxs-file-pdf text-lg'></i>
</a>

                                                    <a href="#" onclick="if(confirm('Bạn có chắc chắn muốn xóa đề thi này? Tất cả kết quả thi liên quan cũng sẽ bị xóa.')) { window.location.href='${pageContext.request.contextPath}/teacher/exams/delete/${exam.examId}'; return false; }" 
                                                       class="p-2 text-red-600 hover:bg-red-50 rounded-lg transition-colors tooltip relative group" title="Xóa">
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
        </div>
    </main>

</body>
</html>