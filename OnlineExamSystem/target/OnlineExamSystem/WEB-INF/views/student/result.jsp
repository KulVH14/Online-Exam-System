<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kết quả bài thi - ${exam.examName}</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: { extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } }, fontFamily: { roboto: ['Roboto', 'sans-serif'] } }
        }
    </script>
    <style>
        body { font-family: 'Roboto', sans-serif; background-color: #F1F5F8; }
    </style>
</head>
<body class="min-h-screen flex flex-col relative pb-20">

    <nav class="bg-white border-b border-gray-200 shadow-sm">
        <div class="max-w-4xl mx-auto px-4 py-3 flex justify-between items-center">
            <div class="flex items-center text-theme-1 font-bold text-lg">
                <i class='bx bxs-graduation text-2xl mr-2'></i> Exam Online System
            </div>
            <div class="flex items-center gap-4">
                <a href="${pageContext.request.contextPath}/profile/change-password" class="px-4 py-1.5 bg-gray-100 hover:bg-gray-200 text-gray-700 text-sm font-medium rounded-lg transition-colors" title="Đổi mật khẩu">
                    <i class='bx bx-lock-alt text-lg'></i>
                </a>
                <a href="${pageContext.request.contextPath}/student/dashboard" class="px-4 py-1.5 bg-gray-100 hover:bg-gray-200 text-gray-700 text-sm font-medium rounded-lg transition-colors">
                    <i class='bx bx-home mr-1'></i> Về trang chủ
                </a>
            </div>
        </div>
    </nav>

    <div class="flex-1 flex items-center justify-center p-4">
        <div class="bg-white w-full max-w-lg rounded-3xl shadow-lg border border-gray-100 overflow-hidden text-center">
            <div class="bg-theme-1 py-4 px-6 text-white">
                <h3 class="font-bold text-lg truncate">${exam.examName}</h3>
            </div>
            
            <div class="p-8 flex flex-col items-center">
                <c:if test="${not empty cheatMessage}">
                    <div class="w-full bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl text-sm mb-6 font-medium shadow-sm flex flex-col items-center">
                        <i class='bx bx-error-circle text-3xl mb-1'></i>
                        <span>${cheatMessage}</span>
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${exam.publishScore}">
                        <div class="inline-flex items-center justify-center w-32 h-32 rounded-full border-4 ${score >= 5 ? 'border-green-400 bg-green-50' : 'border-red-400 bg-red-50'} mb-4 shadow-inner relative">
                            <span class="text-5xl font-black ${score >= 5 ? 'text-green-600' : 'text-red-600'}">${score}</span>
                        </div>
                        <p class="text-gray-500 font-medium mb-6 uppercase tracking-wider text-sm">Điểm số của bạn</p>
                        
                        <div class="w-full bg-gray-50 rounded-2xl p-4 border border-gray-100 mb-6 flex justify-around">
                            <div class="text-center">
                                <p class="text-xs text-gray-500 font-medium uppercase mb-1">Trả lời đúng</p>
                                <p class="text-xl font-bold text-gray-800">${correct} / ${total}</p>
                            </div>
                            <div class="w-px bg-gray-200"></div>
                            <div class="text-center">
                                <p class="text-xs text-gray-500 font-medium uppercase mb-1">Trạng thái</p>
                                <p class="text-lg font-bold ${score >= 5 ? 'text-green-600' : 'text-red-600'}">
                                    ${score >= 5 ? 'Đạt ✅' : 'Chưa đạt ❌'}
                                </p>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="inline-flex items-center justify-center w-28 h-28 rounded-full border-4 border-yellow-400 bg-yellow-50 mb-4 shadow-inner">
                            <i class='bx bx-lock text-5xl text-yellow-600'></i>
                        </div>
                        <h3 class="text-xl font-bold text-gray-800 mb-2">Đã nộp bài thành công</h3>
                        <p class="text-gray-500 font-medium mb-6 text-sm">Giáo viên đã thiết lập ẩn điểm cho bài thi này. Vui lòng chờ thông báo sau.</p>
                    </c:otherwise>
                </c:choose>
                
                <div class="flex flex-col gap-3 w-full mt-2">
                    <c:if test="${empty cheatMessage}">
                        <a href="${pageContext.request.contextPath}/student/review-exam/${resultId}" class="w-full inline-flex items-center justify-center px-6 py-3.5 bg-gradient-to-r from-blue-600 to-purple-600 hover:from-blue-700 hover:to-purple-700 text-white font-bold rounded-xl shadow-md transition-transform transform hover:-translate-y-0.5">
                            <i class='bx bx-book-open mr-2 text-xl'></i> Xem lại Đề & Hỏi AI
                        </a>
                    </c:if>
                    <a href="${pageContext.request.contextPath}/student/dashboard" class="w-full inline-flex items-center justify-center px-6 py-3.5 bg-gray-100 hover:bg-gray-200 text-gray-700 font-bold rounded-xl transition-colors">
                        Về trang chủ
                    </a>
                </div>
            </div>
        </div>
    </div>

</body>
</html>