<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đổi Mật Khẩu - Exam Online System</title>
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
<body class="bg-theme-2 min-h-screen flex flex-col items-center justify-center p-4">

    <c:set var="backLink" value="${pageContext.request.contextPath}/student/dashboard" />
    <c:if test="${currentUser.role == 'Admin'}"><c:set var="backLink" value="${pageContext.request.contextPath}/admin/dashboard" /></c:if>
    <c:if test="${currentUser.role == 'Teacher'}"><c:set var="backLink" value="${pageContext.request.contextPath}/teacher/exams" /></c:if>

    <div class="w-full max-w-md">
        <a href="${backLink}" class="inline-flex items-center text-gray-500 hover:text-theme-1 mb-4 transition-colors font-medium">
            <i class='bx bx-arrow-back mr-2 text-xl'></i> Quay lại hệ thống
        </a>

        <div class="bg-white rounded-2xl shadow-lg border border-gray-100 overflow-hidden">
            <div class="bg-theme-1 p-6 text-center text-white">
                <i class='bx bx-lock-alt text-4xl mb-2'></i>
                <h2 class="text-xl font-bold">Đổi Mật Khẩu</h2>
                <p class="text-blue-100 text-sm mt-1">${currentUser.fullName}</p>
            </div>

            <div class="p-6 sm:p-8">
                <c:if test="${not empty error}">
                    <div class="bg-red-50 border-l-4 border-red-500 text-red-700 p-3 rounded text-sm mb-6 flex items-center shadow-sm">
                        <i class='bx bx-error-circle text-lg mr-2'></i> ${error}
                    </div>
                </c:if>
                <c:if test="${not empty success}">
                    <div class="bg-green-50 border-l-4 border-green-500 text-green-700 p-3 rounded text-sm mb-6 flex items-center shadow-sm">
                        <i class='bx bx-check-circle text-lg mr-2'></i> ${success}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/profile/change-password" method="POST" class="space-y-4">
                    <div>
                        <label class="block text-sm font-bold text-gray-700 mb-1">Mật khẩu hiện tại</label>
                        <input type="password" name="oldPassword" required placeholder="••••••••"
                               class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-gray-700 mb-1">Mật khẩu mới</label>
                        <input type="password" name="newPassword" required placeholder="Nhập mật khẩu mới"
                               class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                    </div>
                    <div>
                        <label class="block text-sm font-bold text-gray-700 mb-1">Xác nhận mật khẩu mới</label>
                        <input type="password" name="confirmPassword" required placeholder="Nhập lại mật khẩu mới"
                               class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                    </div>

                    <button type="submit" class="w-full mt-6 py-3 px-4 bg-theme-1 hover:bg-blue-800 text-white font-bold rounded-lg shadow-md transition-transform transform hover:-translate-y-0.5 flex items-center justify-center">
                        <i class='bx bx-check-shield mr-2 text-xl'></i> Cập nhật mật khẩu
                    </button>
                </form>
            </div>
        </div>
    </div>

</body>
</html>