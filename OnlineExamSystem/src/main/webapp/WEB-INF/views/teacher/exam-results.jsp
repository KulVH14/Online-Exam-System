<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kết quả: ${exam.examName}</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { theme: { extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } }, fontFamily: { roboto: ['Roboto', 'sans-serif'] } } }
    </script>
    <style>body { font-family: 'Roboto', sans-serif; background: #F1F5F8; }</style>
</head>
<body class="flex flex-col h-screen overflow-hidden">

    <header class="h-16 bg-white border-b border-gray-200 flex items-center justify-between px-6 shrink-0 shadow-sm z-10">
        <div class="flex items-center">
            <a href="${pageContext.request.contextPath}/teacher/exams" class="mr-4 text-gray-400 hover:text-theme-1"><i class='bx bx-arrow-back text-2xl'></i></a>
            <div>
                <h1 class="text-lg font-bold text-gray-800">Bảng Điểm Tổng Hợp</h1>
                <p class="text-xs text-gray-500">${exam.examName}</p>
            </div>
        </div>
        
        <a href="${pageContext.request.contextPath}/teacher/exams/results/export/${exam.examId}" class="px-4 py-2 bg-green-50 text-green-600 hover:bg-green-100 text-sm font-medium rounded-lg border border-green-200 flex items-center transition-colors">
            <i class='bx bx-export mr-1.5'></i> Xuất CSV
        </a>
    </header>

    <main class="flex-1 overflow-y-auto p-4 sm:p-6 lg:p-8">
        <div class="max-w-7xl mx-auto">
            
            <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
                <div class="bg-white rounded-xl p-5 border border-gray-200 shadow-sm flex items-center">
                    <div class="w-12 h-12 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center text-2xl mr-4"><i class='bx bx-user'></i></div>
                    <div><p class="text-sm text-gray-500">Đã nộp bài</p><p class="text-xl font-bold text-gray-800">${results.size()} lượt nộp</p></div>
                </div>
            </div>

            <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="bg-gray-50 border-b border-gray-200 text-xs uppercase tracking-wider text-gray-500">
                                <th class="px-6 py-4 font-medium w-16 text-center">STT</th>
                                <th class="px-6 py-4 font-medium w-48">Học sinh</th>
                                <th class="px-6 py-4 font-medium text-center w-32">Điểm số</th>
                                <th class="px-6 py-4 font-medium text-center w-32">Gian lận</th>
                                <th class="px-6 py-4 font-medium text-center w-40">Thời gian nộp</th>
                                <th class="px-6 py-4 font-medium min-w-[300px]">AI Nhận xét (Gemini)</th>
                                <th class="px-6 py-4 font-medium text-center w-24">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-100">
                            <c:choose>
                                <c:when test="${empty results}">
                                    <tr><td colspan="7" class="px-6 py-12 text-center text-gray-500">Chưa có học sinh nào nộp bài.</td></tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="r" items="${results}" varStatus="st">
                                        <tr class="hover:bg-gray-50 transition-colors">
                                            <td class="px-6 py-4 text-center text-sm text-gray-500">${st.index + 1}</td>
                                            <td class="px-6 py-4 font-medium text-gray-800">${r.studentName}</td>
                                            <td class="px-6 py-4 text-center">
                                                <span class="inline-flex items-center justify-center w-10 h-10 rounded-full ${r.score >= 5 ? 'bg-green-50 text-green-700 border-green-200' : 'bg-red-50 text-red-700 border-red-200'} border text-sm font-bold shadow-sm">
                                                    ${r.score}
                                                </span>
                                            </td>
                                            <td class="px-6 py-4 text-center">
                                                <c:if test="${r.cheating}">
                                                    <span class="inline-flex items-center px-2.5 py-1 rounded bg-red-100 text-red-800 text-xs font-bold border border-red-200">
                                                        <i class='bx bx-error-circle mr-1'></i> Có
                                                    </span>
                                                </c:if>
                                                <c:if test="${!r.cheating}">
                                                    <span class="text-gray-400 text-sm">-</span>
                                                </c:if>
                                            </td>
                                            <td class="px-6 py-4 text-center text-sm text-gray-500">
                                                ${r.submittedAt}
                                            </td>
                                            <td class="px-6 py-4" id="ai-review-cell-${r.resultId}">
                                                <c:choose>
                                                    <c:when test="${not empty r.aiReview}">
                                                        <div class="flex items-start">
                                                            <i class='bx bx-bot text-purple-500 text-lg mr-2 mt-0.5 shrink-0'></i>
                                                            <p class="text-xs text-gray-600 italic leading-relaxed">${r.aiReview}</p>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <button onclick="fetchAiReview(${r.resultId})" class="px-3 py-1.5 bg-purple-50 hover:bg-purple-100 text-purple-600 text-xs font-medium rounded-lg border border-purple-200 transition-colors flex items-center">
                                                            <i class='bx bx-bot mr-1.5'></i> Xin AI nhận xét
                                                        </button>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="px-6 py-4 text-center">
                                                <a href="${pageContext.request.contextPath}/teacher/exams/results/delete/${r.resultId}?examId=${exam.examId}" 
                                                   onclick="return confirm('Xóa kết quả của học sinh này?')" 
                                                   class="text-red-500 hover:text-red-700 bg-red-50 hover:bg-red-100 p-2 rounded-md inline-block transition-colors" title="Xóa kết quả">
                                                    <i class='bx bx-trash text-lg'></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>

    <script>
    async function fetchAiReview(resultId) {
        const cell = document.getElementById('ai-review-cell-' + resultId);
        cell.innerHTML = `<span class="text-xs text-purple-500 flex items-center"><i class='bx bx-loader-alt bx-spin mr-1.5'></i> AI đang suy nghĩ...</span>`;
        
        try {
            const formData = new URLSearchParams();
            formData.append('resultId', resultId);
            
            const response = await fetch('${pageContext.request.contextPath}/teacher/exams/results/generate-ai-review', {
                method: 'POST',
                body: formData
            });
            const text = await response.text();
            
            cell.innerHTML = `
                <div class="flex items-start">
                    <i class='bx bx-bot text-purple-500 text-lg mr-2 mt-0.5 shrink-0'></i>
                    <p class="text-xs text-gray-600 italic leading-relaxed">\${text}</p>
                </div>`;
        } catch (error) {
            cell.innerHTML = `<span class="text-xs text-red-500 flex items-center"><i class='bx bx-error mr-1.5'></i> Lỗi kết nối. Vui lòng thử lại.</span>`;
        }
    }
    </script>
</body>
</html>