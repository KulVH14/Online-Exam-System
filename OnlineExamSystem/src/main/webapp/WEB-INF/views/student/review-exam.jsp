<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xem lại bài - ${exam.examName}</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/contrib/auto-render.min.js" 
            onload="renderMathInElement(document.body,{delimiters:[{left:'$$',right:'$$',display:true},{left:'$',right:'$',display:false}]});"></script>
            
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body { font-family: 'Roboto', sans-serif; }
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }
    </style>
</head>
<body class="bg-gray-100 h-screen flex flex-col overflow-hidden">

    <nav class="h-14 bg-white border-b border-gray-200 flex items-center justify-between px-4 sm:px-6 shrink-0 z-10 shadow-sm">
        <div class="font-bold text-gray-800 text-lg flex items-center truncate">
            <i class='bx bx-book-open text-blue-600 mr-2'></i> Xem lại: ${exam.examName}
            <span class="ml-4 text-sm font-medium bg-gray-100 px-3 py-1 rounded text-gray-600">Điểm số: <strong class="text-blue-600">${resultScore}</strong></span>
        </div>
        <div class="flex items-center">
            <a href="${pageContext.request.contextPath}/profile/change-password" class="text-gray-500 hover:text-blue-600 font-medium text-sm flex items-center shrink-0 ml-4" title="Đổi mật khẩu">
                <i class='bx bx-lock-alt text-lg'></i>
            </a>
            <a href="${pageContext.request.contextPath}/student/dashboard" class="text-gray-500 hover:text-blue-600 font-medium text-sm flex items-center shrink-0 ml-4">
                <i class='bx bx-arrow-back mr-1'></i> Về trang chủ
            </a>
        </div>
    </nav>

    <div class="flex-1 flex flex-col lg:flex-row overflow-hidden">
        <div class="w-full lg:w-3/5 h-1/2 lg:h-full overflow-y-auto p-4 sm:p-6 bg-gray-50 border-b lg:border-b-0 lg:border-r border-gray-200">
            <c:forEach var="q" items="${exam.questions}" varStatus="st">
                <div class="bg-white rounded-xl shadow-sm border border-gray-200 mb-6 p-5 sm:p-6" id="q_box_${st.index}">
                    <div class="flex items-start mb-4">
                        <span class="w-8 h-8 rounded-full bg-blue-100 text-blue-700 font-bold flex items-center justify-center mr-3 shrink-0">${st.index + 1}</span>
                        <div class="text-gray-800 font-medium pt-1 leading-relaxed" id="q_content_${st.index}">${q.content}</div>
                    </div>
                    <c:if test="${not empty q.imageUrl}">
                        <div class="ml-11 mb-4">
                            <img src="${q.imageUrl}" class="max-h-48 rounded-lg border border-gray-200 object-contain">
                        </div>
                    </c:if>
                    
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-3 ml-0 sm:ml-11 mb-4 text-sm" id="q_opts_${st.index}">
                        <c:forEach var="opt" items="${['A', 'B', 'C', 'D']}">
                            <c:set var="optText" value="${opt == 'A' ? q.optionA : (opt == 'B' ? q.optionB : (opt == 'C' ? q.optionC : q.optionD))}" />
                            <c:set var="isCorrect" value="${q.correctAns == opt}" />
                            <c:set var="isStudentChoice" value="${studentAnswers[q.questionId] == opt}" />
                            
                            <c:set var="cssClass" value="bg-gray-50 border-gray-100 text-gray-700 hover:bg-gray-100" />
                            <c:if test="${isCorrect}">
                                <c:set var="cssClass" value="bg-green-50 border-green-400 text-green-800 font-bold shadow-sm" />
                            </c:if>
                            <c:if test="${isStudentChoice && !isCorrect}">
                                <c:set var="cssClass" value="bg-red-50 border-red-400 text-red-800 font-bold shadow-sm" />
                            </c:if>

                            <div class="p-3 border rounded-xl relative transition-colors ${cssClass}">
                                <span class="pr-6 block leading-relaxed">${opt}. ${optText}</span>
                                <c:if test="${isCorrect}">
                                    <i class='bx bxs-check-circle absolute right-3 top-1/2 transform -translate-y-1/2 text-green-500 text-xl'></i>
                                </c:if>
                                <c:if test="${isStudentChoice && !isCorrect}">
                                    <i class='bx bxs-x-circle absolute right-3 top-1/2 transform -translate-y-1/2 text-red-500 text-xl'></i>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>

                    <c:if test="${empty studentAnswers[q.questionId]}">
                        <div class="ml-0 sm:ml-11 mb-4 text-xs font-bold text-yellow-600 bg-yellow-50 inline-block px-3 py-1.5 rounded-lg border border-yellow-200">
                            <i class='bx bx-info-circle mr-1'></i> Bạn đã bỏ trống câu này
                        </div>
                    </c:if>

                    <div class="ml-0 sm:ml-11 flex justify-between items-center border-t border-gray-100 pt-3">
                        <div class="text-sm text-gray-500">Đáp án chuẩn: <span class="font-bold text-green-600">${q.correctAns}</span></div>
                        <button onclick="askAIspecific(${st.index})" class="px-4 py-2 bg-gradient-to-r from-yellow-400 to-orange-500 hover:from-yellow-500 hover:to-orange-600 text-white text-xs font-bold rounded-lg shadow-sm transition-transform transform hover:-translate-y-0.5 flex items-center">
                            <i class='bx bx-bot mr-1.5 text-lg'></i> Hỏi AI câu này
                        </button>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div class="w-full lg:w-2/5 h-1/2 lg:h-full bg-white flex flex-col border-t lg:border-t-0">
            <div class="h-14 bg-gradient-to-r from-yellow-400 to-orange-500 text-white flex items-center px-4 font-bold shrink-0 shadow-sm z-10">
                <i class='bx bx-bot text-2xl mr-2'></i> Trợ giảng AI (Gemini)
            </div>
            
            <div id="chatHistory" class="flex-1 p-4 overflow-y-auto bg-slate-50 flex flex-col gap-4 text-sm">
                <div class="flex items-start gap-2.5">
                    <div class="w-8 h-8 rounded-full bg-orange-100 flex items-center justify-center shrink-0 text-lg shadow-sm border border-orange-200">🤖</div>
                    <div class="bg-white border border-gray-200 p-3 rounded-2xl rounded-tl-none shadow-sm text-gray-700">
                        Chào ${currentUser.fullName}! Nhấn nút <b>"Hỏi AI câu này"</b> ở đề thi bên trái, hoặc gõ trực tiếp câu hỏi của bạn vào ô bên dưới để tớ giải thích nhé.
                    </div>
                </div>
            </div>

            <div class="p-3 sm:p-4 bg-white border-t border-gray-200 shrink-0">
                <div class="flex items-center gap-2 relative">
                    <input type="text" id="chatInput" onkeypress="if(event.key === 'Enter') sendMessage()" placeholder="Hỏi AI tại đây..." autocomplete="off"
                           class="flex-1 px-4 py-3 bg-gray-100 border border-gray-200 rounded-full focus:outline-none focus:ring-2 focus:ring-orange-400 focus:bg-white transition-colors text-sm">
                    <button onclick="sendMessage()" class="w-12 h-12 bg-orange-500 hover:bg-orange-600 text-white rounded-full flex items-center justify-center transition-transform transform hover:scale-105 shadow-md shrink-0">
                        <i class='bx bx-send text-xl'></i>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Lấy nội dung câu hỏi gán sang ô chat
        function askAIspecific(index) {
            const content = document.getElementById('q_content_' + index).innerText;
            const opts = document.getElementById('q_opts_' + index).innerText.replace(/\n+/g, ' | ');
            const prompt = `Hãy giải thích chi tiết giúp tôi câu hỏi này: "\${content}".\nCác đáp án là: \${opts}`;
            
            document.getElementById('chatInput').value = prompt;
            document.getElementById('chatInput').focus();
            sendMessage();
        }

        async function sendMessage() {
            const input = document.getElementById('chatInput');
            const history = document.getElementById('chatHistory');
            const msg = input.value.trim();
            if (!msg) return;

            // Tin nhắn user
            history.innerHTML += `
                <div class="flex items-start gap-2.5 flex-row-reverse">
                    <div class="w-8 h-8 rounded-full bg-blue-600 text-white flex items-center justify-center shrink-0 text-sm shadow-sm border border-blue-700"><i class='bx bx-user'></i></div>
                    <div class="bg-blue-600 text-white p-3 rounded-2xl rounded-tr-none shadow-sm max-w-[85%] whitespace-pre-wrap">\${msg}</div>
                </div>`;
            input.value = '';
            history.scrollTop = history.scrollHeight;

            // Indicator chờ AI
            const loadingId = 'loading-' + Date.now();
            history.innerHTML += `
                <div id="\${loadingId}" class="flex items-start gap-2.5">
                    <div class="w-8 h-8 rounded-full bg-orange-100 flex items-center justify-center shrink-0 text-lg shadow-sm border border-orange-200">🤖</div>
                    <div class="bg-white border border-gray-200 p-3 rounded-2xl rounded-tl-none shadow-sm flex gap-1 items-center h-[46px]">
                        <span class="w-2 h-2 bg-gray-400 rounded-full animate-bounce"></span>
                        <span class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay: 0.1s"></span>
                        <span class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay: 0.2s"></span>
                    </div>
                </div>`;
            history.scrollTop = history.scrollHeight;
            
            try {
                const formData = new URLSearchParams();
                formData.append('question', msg);
                
                const response = await fetch('${pageContext.request.contextPath}/student/ai-chat/ask', {
                    method: 'POST', body: formData
                });
                const text = await response.text();
                
                document.getElementById(loadingId).remove();
                
                
                // Tiền xử lý văn bản AI trước khi in ra HTML
                let formattedText = text
                    .replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>') // Xử lý in đậm
                    .replace(/### (.*?)\n/g, '<h3 class="font-bold text-lg text-orange-600 mt-4 mb-2">$1</h3>') // Xử lý tiêu đề
                    .replace(/\n/g, '<br>'); // Ép ngắt dòng để không bị dính chùm và sửa lỗi KaTeX

                // Trả lời của AI
                const replyDiv = document.createElement('div');
                replyDiv.className = "flex items-start gap-2.5 mb-2";
                replyDiv.innerHTML = `
                    <div class="w-8 h-8 rounded-full bg-orange-100 flex items-center justify-center shrink-0 text-lg mt-1 shadow-sm border border-orange-200">🤖</div>
                    <div class="bg-white border border-gray-200 text-gray-800 p-4 rounded-2xl rounded-tl-none shadow-sm max-w-[90%] overflow-x-auto ai-msg-content leading-relaxed">
                        \${formattedText}
                    </div>`;
                
                history.appendChild(replyDiv);
                
                // Gắn lại KaTeX cho nội dung do AI vừa nhả ra
                renderMathInElement(replyDiv.querySelector('.ai-msg-content'), {
                    delimiters: [
                        {left: '$$', right: '$$', display: true},
                        {left: '$', right: '$', display: false}
                    ]
                });
                history.scrollTop = history.scrollHeight;
            } catch (error) {
                document.getElementById(loadingId).innerHTML = `<div class="bg-red-50 text-red-500 p-3 rounded-2xl rounded-tl-none text-xs font-medium border border-red-100">Lỗi kết nối AI! Vui lòng thử lại.</div>`;
            }
        }
    </script>
</body>
</html>