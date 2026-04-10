<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Preview & Chỉnh sửa Import - Exam Online System</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/contrib/auto-render.min.js"
            onload="renderMathInElement(document.body,{delimiters:[{left:'$$',right:'$$',display:true},{left:'$',right:'$',display:false}]});"></script>

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { theme: { extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } }, fontFamily: { roboto: ['Roboto', 'sans-serif'] } } }
    </script>
    <style>
        body { font-family: 'Roboto', sans-serif; background: #F1F5F8; }
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }
        .katex { font-size: 1.1em !important; } /* Tăng size cho dễ nhìn */
    </style>
</head>
<body class="flex flex-col h-screen overflow-hidden">

    <header class="h-16 bg-white border-b border-gray-200 flex items-center justify-between px-6 shrink-0 shadow-sm z-10">
        <div class="flex items-center">
            <a href="${pageContext.request.contextPath}/teacher/import" class="mr-4 text-gray-400 hover:text-theme-1"><i class='bx bx-arrow-back text-2xl'></i></a>
            <h1 class="text-lg font-bold text-gray-800"><i class='bx bx-columns text-theme-1 mr-2'></i>Kiểm tra & Chỉnh sửa Câu hỏi</h1>
        </div>
        <div class="text-sm font-medium text-gray-500 bg-gray-100 px-3 py-1.5 rounded-lg">
            Tổng cộng: <span class="text-theme-1 font-bold">${parsedQuestions.size()}</span> câu hợp lệ
        </div>
    </header>

    <main class="flex-1 flex overflow-hidden">
        
        <div class="w-1/2 flex flex-col border-r border-gray-300 bg-white">
            <form action="${pageContext.request.contextPath}/teacher/import/preview/update" method="POST" class="flex flex-col h-full">
                <div class="p-3 bg-gray-50 border-b border-gray-200 flex justify-between items-center shrink-0">
                    <span class="font-bold text-gray-700 text-sm"><i class='bx bx-code-alt mr-1'></i> Nội dung thô (Markdown)</span>
                    <button type="submit" class="px-3 py-1.5 bg-yellow-500 hover:bg-yellow-600 text-white text-xs font-bold rounded shadow-sm flex items-center transition-colors">
                        <i class='bx bx-refresh mr-1'></i> Cập nhật Preview
                    </button>
                </div>
                <textarea name="rawMarkdown" class="flex-1 w-full p-4 focus:outline-none resize-none font-mono text-sm text-gray-700 bg-[#fbfbfb]" spellcheck="false">${rawMarkdown}</textarea>
            </form>
        </div>

        <form action="${pageContext.request.contextPath}/teacher/import/save" method="POST" class="w-1/2 flex flex-col bg-gray-100 relative">
            
            <div class="p-3 bg-gray-50 border-b border-gray-200 shrink-0 flex justify-between items-center">
                <span class="font-bold text-gray-700 text-sm"><i class='bx bx-check-shield mr-1 text-green-600'></i> Kết quả nhận diện</span>
                <span class="text-xs text-blue-600 font-medium italic">* Click vào đáp án để đổi lại nếu nhận diện sai</span>
            </div>
            
            <div class="flex-1 overflow-y-auto p-4 space-y-4 pb-40"> 
                <c:forEach var="q" items="${parsedQuestions}" varStatus="st">
                    <div class="bg-white p-4 rounded-xl shadow-sm border border-gray-200">
                        <div class="flex justify-between items-start mb-2">
                            <span class="font-bold text-theme-1 text-sm">Câu ${st.index + 1}</span>
                            <span class="px-2 py-0.5 bg-gray-100 text-gray-600 text-xs font-medium rounded border border-gray-200">Độ khó: ${q.difficulty}</span>
                        </div>
                        <p class="text-gray-800 text-sm mb-3 font-medium">${q.content}</p>
                        
                        <div class="grid grid-cols-2 gap-2 text-xs mb-3">
                            <label class="cursor-pointer">
                                <input type="radio" name="correct_${st.index}" value="A" class="peer hidden" ${q.correctAns == 'A' ? 'checked' : ''}>
                                <div class="p-2 border border-gray-100 rounded bg-gray-50 peer-checked:ring-2 peer-checked:ring-green-500 peer-checked:bg-green-50 transition-all hover:bg-gray-100">
                                    <span class="font-bold">A.</span> ${q.optionA}
                                </div>
                            </label>

                            <label class="cursor-pointer">
                                <input type="radio" name="correct_${st.index}" value="B" class="peer hidden" ${q.correctAns == 'B' ? 'checked' : ''}>
                                <div class="p-2 border border-gray-100 rounded bg-gray-50 peer-checked:ring-2 peer-checked:ring-green-500 peer-checked:bg-green-50 transition-all hover:bg-gray-100">
                                    <span class="font-bold">B.</span> ${q.optionB}
                                </div>
                            </label>

                            <label class="cursor-pointer">
                                <input type="radio" name="correct_${st.index}" value="C" class="peer hidden" ${q.correctAns == 'C' ? 'checked' : ''}>
                                <div class="p-2 border border-gray-100 rounded bg-gray-50 peer-checked:ring-2 peer-checked:ring-green-500 peer-checked:bg-green-50 transition-all hover:bg-gray-100">
                                    <span class="font-bold">C.</span> ${q.optionC}
                                </div>
                            </label>

                            <label class="cursor-pointer">
                                <input type="radio" name="correct_${st.index}" value="D" class="peer hidden" ${q.correctAns == 'D' ? 'checked' : ''}>
                                <div class="p-2 border border-gray-100 rounded bg-gray-50 peer-checked:ring-2 peer-checked:ring-green-500 peer-checked:bg-green-50 transition-all hover:bg-gray-100">
                                    <span class="font-bold">D.</span> ${q.optionD}
                                </div>
                            </label>
                        </div>
                        
                        <c:if test="${not empty q.explanation}">
                            <div class="text-xs text-gray-600 bg-blue-50/50 p-2 rounded border border-blue-100">
                                <span class="font-bold text-blue-600">Giải thích:</span> ${q.explanation}
                            </div>
                        </c:if>
                    </div>
                </c:forEach>
            </div>

            <div class="absolute bottom-0 left-0 right-0 bg-white border-t border-gray-200 p-4 shadow-[0_-10px_15px_-3px_rgba(0,0,0,0.1)] z-20">
                <div class="flex flex-col gap-3">
                    <div class="flex items-end gap-4">
                        <div class="flex-1">
                            <label class="block text-xs font-bold text-gray-600 mb-1 uppercase">Ngân hàng (Chủ đề / Folder)</label>
                            <div class="relative">
                                <i class='bx bx-folder absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400'></i>
                                <input type="text" name="category" placeholder="VD: Chương 1 - Giải tích" required list="categoryList"
                                       class="w-full pl-9 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                                <datalist id="categoryList">
                                    <option value="Đại số">
                                    <option value="Hình học">
                                    <option value="Đề Thi Thử Đại Học">
                                </datalist>
                            </div>
                        </div>

                        <button type="submit" class="px-6 py-2 h-[38px] bg-green-600 hover:bg-green-700 text-white font-bold rounded-lg shadow-md transition-colors flex items-center">
                            <i class='bx bx-save mr-2 text-xl'></i> Lưu Dữ Liệu
                        </button>
                    </div>

                    <div class="bg-gray-50 p-3 rounded-lg border border-gray-200 flex gap-4 items-center mt-1">
                        <div class="flex items-center shrink-0">
                            <input type="checkbox" id="createExam" name="createExam" value="true" class="w-4 h-4 text-theme-1 rounded border-gray-300 focus:ring-theme-1 cursor-pointer" onchange="toggleExamInputs()">
                            <label for="createExam" class="ml-2 text-sm font-bold text-gray-700 cursor-pointer">Tạo trực tiếp thành Đề Thi</label>
                        </div>
                        
                        <div class="flex-1 flex gap-2 opacity-40 pointer-events-none transition-opacity" id="examInputsGroup">
                            <input type="text" name="examName" placeholder="Tên Đề Thi" class="w-full px-3 py-1.5 border border-gray-300 rounded focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                            <select name="classId" class="w-40 px-3 py-1.5 border border-gray-300 rounded focus:ring-2 focus:ring-theme-1 outline-none text-sm bg-white">
                                <option value="0">-- Chọn lớp --</option>
                                <c:forEach var="tc" items="${teacherClasses}">
                                    <option value="${tc.classId}">${tc.className}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                </div>
            </div>
            
        </form>
    </main>

    <script>
        function toggleExamInputs() {
            const checkbox = document.getElementById('createExam');
            const group = document.getElementById('examInputsGroup');
            const inputs = group.querySelectorAll('input');
            
            if (checkbox.checked) {
                group.classList.remove('opacity-40', 'pointer-events-none');
                inputs.forEach(i => i.setAttribute('required', 'true'));
            } else {
                group.classList.add('opacity-40', 'pointer-events-none');
                inputs.forEach(i => i.removeAttribute('required'));
            }
        }
    </script>
</body>
</html>