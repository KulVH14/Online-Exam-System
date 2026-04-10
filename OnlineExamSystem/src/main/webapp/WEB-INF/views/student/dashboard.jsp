<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ Học sinh - Exam Online System</title>
    
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        theme: {
                            1: '#1C3FAA', 2: '#F1F5F8', 3: '#2e51bb', 5: '#dee7ef',
                        }
                    },
                    fontFamily: { roboto: ['Roboto', 'sans-serif'] }
                }
            }
        }
    </script>
    <style>body { font-family: 'Roboto', sans-serif; }</style>
</head>
<body class="bg-theme-2 text-gray-800 min-h-screen flex flex-col">

    <nav class="bg-white border-b border-theme-5 shadow-sm sticky top-0 z-50">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center">
                    <i class='bx bxs-graduation text-theme-1 text-3xl mr-2'></i>
                    <span class="text-xl font-bold text-theme-1 tracking-tight">Exam Online System <span class="text-sm font-normal text-gray-500 ml-2 border-l pl-2">Student Portal</span></span>
                </div>
                <div class="flex items-center gap-4">
                    <div class="flex items-center gap-2 bg-blue-50 px-3 py-1.5 rounded-full border border-blue-100">
                        <div class="w-8 h-8 rounded-full bg-theme-1 text-white flex items-center justify-center font-bold text-sm shadow-sm">
                            <i class='bx bx-user'></i>
                        </div>
                        <span class="text-sm font-medium text-theme-1 truncate max-w-[120px]">${currentUser.fullName}</span>
                    </div>
                    <div class="h-6 w-px bg-gray-200 mx-1"></div>
                    <a href="${pageContext.request.contextPath}/profile/change-password" class="p-2 text-gray-400 hover:text-theme-1 hover:bg-blue-50 rounded-full transition-colors" title="Đổi mật khẩu">
                        <i class='bx bx-lock-alt text-xl'></i>
                    </a>
                    <a href="${pageContext.request.contextPath}/logout" class="p-2 text-gray-400 hover:text-red-500 hover:bg-red-50 rounded-full transition-colors" title="Đăng xuất">
                        <i class='bx bx-log-out text-xl'></i>
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <main class="flex-1 max-w-7xl mx-auto w-full px-4 sm:px-6 lg:px-8 py-8">
        
        <div class="bg-gradient-to-r from-theme-1 to-blue-500 rounded-2xl shadow-md p-8 mb-8 text-white relative overflow-hidden">
            <div class="relative z-10">
                <h1 class="text-3xl font-bold mb-2">Xin chào, ${currentUser.fullName}! 👋</h1>
                <p class="text-blue-100 text-lg max-w-2xl">Chúc bạn có một ngày học tập hiệu quả. Dưới đây là danh sách các bài thi đang mở dành cho lớp của bạn.</p>
            </div>
            <i class='bx bxs-book-reader absolute -right-4 -bottom-8 text-9xl text-white opacity-10 transform -rotate-12'></i>
        </div>

        <div class="flex items-center justify-between mb-6">
            <h2 class="text-xl font-bold text-gray-800 flex items-center">
                <i class='bx bx-list-ul text-theme-1 mr-2 text-2xl'></i> Bài thi hiện có
            </h2>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <c:choose>
                <c:when test="${empty exams}">
                    <div class="col-span-full bg-white rounded-2xl border border-theme-5 border-dashed p-12 text-center">
                        <div class="w-20 h-20 bg-gray-50 rounded-full flex items-center justify-center mx-auto mb-4">
                            <i class='bx bx-coffee text-4xl text-gray-400'></i>
                        </div>
                        <h3 class="text-lg font-medium text-gray-900">Tuyệt vời!</h3>
                        <p class="text-gray-500 mt-1">Hiện tại bạn không có bài thi nào cần làm.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="exam" items="${exams}">
                        <div class="bg-white rounded-2xl border border-theme-5 shadow-sm hover:shadow-lg hover:-translate-y-1 transition-all duration-300 flex flex-col overflow-hidden group">
                            <div class="h-2 bg-theme-1 w-full"></div>
                            <div class="p-6 flex flex-col flex-1">
                                <div class="flex justify-between items-start mb-4">
                                    <div class="p-3 bg-blue-50 rounded-xl text-theme-1 group-hover:bg-theme-1 group-hover:text-white transition-colors">
                                        <i class='bx bx-file-blank text-2xl'></i>
                                    </div>
                                    <span class="inline-flex items-center px-2.5 py-1 rounded-full text-xs font-medium bg-green-50 text-green-700 border border-green-200">
                                        Đang mở
                                    </span>
                                </div>
                                <h3 class="text-lg font-bold text-gray-900 mb-2 line-clamp-2" title="${exam.examName}">${exam.examName}</h3>
                                
                                <div class="mt-auto space-y-3 pt-4 border-t border-gray-100">
                                    <div class="flex items-center text-sm text-gray-600">
                                        <i class='bx bx-time-five text-gray-400 text-lg mr-2'></i>
                                        Thời gian: <strong class="ml-1 text-gray-800">${exam.durationMin} phút</strong>
                                    </div>
                                </div>
                                
                                <a href="${pageContext.request.contextPath}/student/take-exam/${exam.examId}" class="mt-6 w-full flex items-center justify-center px-4 py-2.5 bg-theme-1 hover:bg-theme-3 text-white text-sm font-medium rounded-xl shadow-sm transition-colors">
                                    Vào thi ngay <i class='bx bx-right-arrow-alt ml-1 text-lg'></i>
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</body>
</html>