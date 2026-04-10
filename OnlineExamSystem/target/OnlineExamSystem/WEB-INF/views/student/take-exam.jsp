<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${exam.examName} - Làm bài</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.10/dist/contrib/auto-render.min.js"
            onload="renderMathInElement(document.body,{delimiters:[{left:'$',right:'$',display:false}]});"></script>

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } },
                fontFamily: { roboto: ['Roboto', 'sans-serif'] }
            }
        }
    </script>
    <style>
        body { font-family: 'Roboto', sans-serif; background-color: #F1F5F8; }
        /* Tùy chỉnh CSS cho thẻ input radio đẹp hơn */
        input[type="radio"]:checked + label { border-color: #1C3FAA; background-color: #E8EEFF; color: #1C3FAA; font-weight: 500;}
        input[type="radio"]:checked + label .opt-char { background-color: #1C3FAA; color: white; }
    </style>
</head>
<body>

<div id="start-screen" class="fixed inset-0 bg-theme-2 z-[9999] flex flex-col items-center justify-center p-4">
    <div class="bg-white p-8 md:p-12 rounded-2xl shadow-lg max-w-2xl w-full text-center border border-gray-100">
        <div class="w-20 h-20 bg-blue-50 text-theme-1 rounded-full flex items-center justify-center mx-auto mb-6">
            <i class='bx bx-laptop text-4xl'></i>
        </div>
        <h2 class="text-2xl md:text-3xl font-bold text-gray-800 mb-4">${exam.examName}</h2>
        
        <div class="bg-red-50 border-l-4 border-red-500 p-4 mb-8 text-left rounded-r-lg">
            <h3 class="text-red-800 font-bold flex items-center text-lg"><i class='bx bx-error-circle mr-2'></i> Quy chế thi quan trọng</h3>
            <ul class="mt-2 text-red-700 text-sm space-y-1 list-disc list-inside">
                <li>Bài thi bắt buộc làm ở chế độ <b>Toàn màn hình</b>.</li>
                <li>Hệ thống sẽ giám sát liên tục. Cảnh báo sẽ hiện lên nếu bạn thoát toàn màn hình, chuyển tab hoặc mở ứng dụng khác.</li>
                <li>Vi phạm <b>quá 3 lần</b>, hệ thống sẽ tự động thu bài và đánh dấu 0 điểm.</li>
                <li>Copyright by FPT University &copy; 2026</li>
            </ul>
        </div>
        
        <button onclick="startExam()" class="w-full sm:w-auto px-8 py-3.5 bg-theme-1 hover:bg-blue-800 text-white text-lg font-bold rounded-xl shadow-md transition-all transform hover:scale-105 flex items-center justify-center mx-auto">
            <i class='bx bx-play-circle mr-2 text-2xl'></i> Bắt đầu làm bài
        </button>
    </div>
</div>

<div id="cheat-warning-screen" style="display: none;" class="fixed inset-0 bg-theme-2 z-[9999] flex flex-col items-center justify-center p-4">
    <div class="bg-white p-8 md:p-12 rounded-2xl shadow-2xl max-w-2xl w-full text-center border border-red-200">
        <div class="w-20 h-20 bg-red-50 text-red-600 rounded-full flex items-center justify-center mx-auto mb-6 animate-bounce">
            <i class='bx bx-error text-5xl'></i>
        </div>
        <h2 class="text-2xl md:text-3xl font-bold text-red-600 mb-4">CẢNH BÁO VI PHẠM!</h2>
        <p class="text-gray-700 text-lg mb-2">Hệ thống phát hiện bạn đã rời khỏi giao diện bài thi.</p>
        <p class="text-gray-500 text-sm mb-6">(Lý do: Thoát toàn màn hình, chuyển tab hoặc mở ứng dụng khác)</p>
        
        <div class="text-xl font-bold text-gray-900 mb-8 bg-red-50 p-4 rounded-xl border border-red-100 inline-block mx-auto">
            Số lần vi phạm: <span id="cheat-count-display" class="text-red-600 text-3xl">1</span><span class="text-gray-500"> / 3</span>
        </div>
        
        <button onclick="resumeExam()" class="w-full sm:w-auto px-8 py-3.5 bg-theme-1 hover:bg-blue-800 text-white text-lg font-bold rounded-xl shadow-md transition-all transform hover:scale-105 flex items-center justify-center mx-auto">
            <i class='bx bx-fullscreen mr-2 text-2xl'></i> Bật Toàn Màn Hình & Tiếp Tục
        </button>
    </div>
</div>

<div id="exam-content" style="display: none;" class="min-h-screen flex flex-col">
    
    <div id="warning-banner" class="hidden sticky top-0 z-50 bg-red-600 text-white text-center py-2 px-4 shadow-md font-medium text-sm">
        <i class='bx bx-error text-lg align-middle mr-1'></i> Cảnh báo: Bạn đã rời khỏi trang thi! Lần vi phạm: <span id="cheat-count" class="font-bold text-lg bg-white text-red-600 px-2 py-0.5 rounded ml-1">0</span>/3
    </div>

    <nav class="bg-white border-b border-gray-200 sticky top-0 z-40 shadow-sm">
        <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between items-center h-16">
                <div class="flex items-center">
                    <i class='bx bxs-graduation text-theme-1 text-2xl mr-2'></i>
                    <span class="text-lg font-bold text-gray-800 truncate max-w-[200px] sm:max-w-md">${exam.examName}</span>
                </div>
                <div class="flex items-center bg-red-50 px-4 py-1.5 rounded-full border border-red-100">
                    <i class='bx bx-timer text-red-600 text-xl mr-2 animate-pulse'></i>
                    <span id="time-display" class="font-bold text-red-600 text-lg tabular-nums tracking-wider">${exam.durationMin}:00</span>
                </div>
            </div>
        </div>
    </nav>

    <main class="flex-1 max-w-4xl mx-auto w-full px-4 py-8 pb-32">
        <form id="examForm" method="POST" action="${pageContext.request.contextPath}/student/submit-exam">
            <input type="hidden" name="examId" value="${exam.examId}">
            <input type="hidden" name="isCheating" id="isCheatingInput" value="false">

            <c:forEach var="q" items="${exam.questions}" varStatus="st">
                <div class="bg-white rounded-2xl shadow-sm border border-gray-200 mb-6 overflow-hidden">
                    <div class="p-5 sm:p-6 border-b border-gray-100 bg-gray-50/50">
                        <div class="flex items-start">
                            <span class="inline-flex items-center justify-center w-8 h-8 rounded-full bg-theme-1 text-white font-bold text-sm shrink-0 mr-3 shadow-sm">
                                ${st.index + 1}
                            </span>
                            <div class="text-base sm:text-lg text-gray-800 pt-1 leading-relaxed">
                                ${q.content}
                            </div>
                        </div>
                        <c:if test="${not empty q.imageUrl}">
                            <div class="mt-4 ml-11">
                                <img src="${q.imageUrl}" class="rounded-lg border border-gray-200 shadow-sm max-h-60 object-contain bg-white">
                            </div>
                        </c:if>
                    </div>

                    <div class="p-5 sm:p-6 ml-0 sm:ml-11">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-3 sm:gap-4">
                            <c:forEach var="opt" items="${['A','B','C','D']}">
                                <div class="relative">
                                    <input class="sr-only peer" type="radio" name="ans_${q.questionId}" value="${opt}" id="q${q.questionId}_${opt}">
                                    <label for="q${q.questionId}_${opt}" class="flex items-center p-3 sm:p-4 border-2 border-gray-100 rounded-xl cursor-pointer transition-all hover:bg-gray-50 peer-checked:border-theme-1 peer-checked:bg-blue-50/50">
                                        <span class="opt-char w-7 h-7 flex items-center justify-center rounded-lg bg-gray-100 text-gray-600 font-bold text-sm mr-3 shrink-0 transition-colors peer-checked:bg-theme-1 peer-checked:text-white">
                                            ${opt}
                                        </span>
                                        <span class="text-gray-700 text-sm sm:text-base">
                                            <c:choose>
                                                <c:when test="${opt == 'A'}">${q.optionA}</c:when>
                                                <c:when test="${opt == 'B'}">${q.optionB}</c:when>
                                                <c:when test="${opt == 'C'}">${q.optionC}</c:when>
                                                <c:when test="${opt == 'D'}">${q.optionD}</c:when>
                                            </c:choose>
                                        </span>
                                    </label>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </c:forEach>

            <div class="fixed bottom-0 left-0 right-0 bg-white/80 backdrop-blur-md border-t border-gray-200 p-4 z-40 flex justify-center shadow-[0_-4px_10px_rgba(0,0,0,0.05)]">
                <button type="button" onclick="confirmSubmit()" class="flex items-center px-10 py-3 bg-green-600 hover:bg-green-700 text-white text-lg font-bold rounded-xl shadow-lg transition-transform transform hover:-translate-y-1">
                    <i class='bx bx-send mr-2 text-xl'></i> Nộp bài thi
                </button>
            </div>
        </form>
    </main>
</div>

<script>
let isSubmitting = false;
let examStarted = false; 
let isWarningOpen = false; // Cờ trạng thái: Màn hình phạt đang mở hay không

// ==========================================
// 1. KHỞI ĐỘNG BÀI THI
// ==========================================
function startExam() {
    let elem = document.documentElement;
    let requestFS = elem.requestFullscreen || elem.webkitRequestFullscreen || elem.msRequestFullscreen;

    // Đổi giao diện sang form làm bài và chạy đồng hồ
    document.getElementById('start-screen').style.display = 'none';
    document.getElementById('exam-content').style.display = 'flex';
    examStarted = true; 
    startTimer();

    // Yêu cầu trình duyệt bật Fullscreen (nếu user bấm Cancel, radar sẽ quét và phạt sau)
    if (requestFS) {
        requestFS.call(elem).catch(err => {
            console.log("User denied initial fullscreen");
        });
    }

    // Khởi động "Radar Tội Phạm" - Quét 3 giây/lần
    setInterval(() => {
        if (examStarted && !isSubmitting && !isWarningOpen && !document.fullscreenElement) {
            handleCheat();
        }
    }, 3000);
}

// ==========================================
// 2. ĐẾM THỜI GIAN
// ==========================================
let totalSeconds = ${exam.durationMin} * 60;
let timerInterval;

function startTimer() {
    const display = document.getElementById('time-display');
    timerInterval = setInterval(() => {
        // Đóng băng thời gian khi đang hiện bảng phạt (tùy chọn)
        if(isWarningOpen) return; 

        totalSeconds--;
        const m = Math.floor(totalSeconds / 60).toString().padStart(2, '0');
        const s = (totalSeconds % 60).toString().padStart(2, '0');
        display.textContent = m + ':' + s;
        
        if(totalSeconds < 60) {
            display.classList.add('animate-pulse');
        }

        if (totalSeconds <= 0) {
            clearInterval(timerInterval);
            isSubmitting = true;
            document.getElementById('examForm').submit();
        }
    }, 1000);
}

// ==========================================
// 3. NỘP BÀI THI
// ==========================================
function confirmSubmit() {
    isSubmitting = true; 
    if (confirm('Bạn có chắc chắn muốn nộp bài? Hãy kiểm tra lại các câu chưa điền.')) {
        clearInterval(timerInterval);
        document.getElementById('examForm').submit();
    } else {
        isSubmitting = false; 
        if (!document.fullscreenElement && document.documentElement.requestFullscreen) {
            document.documentElement.requestFullscreen().catch(e => {});
        }
    }
}

// ==========================================
// 4. HỆ THỐNG ANTI-CHEAT TRẤN PHÁI
// ==========================================
let cheatCount = 0;
const MAX_CHEAT = 3;

// Hàm xử lý khi bắt được lỗi gian lận
function handleCheat() {
    // Nếu chưa vào thi, đang nộp bài, hoặc bảng phạt đang mở -> bỏ qua
    if (!examStarted || isSubmitting || isWarningOpen) return;

    isWarningOpen = true; // Bật cờ khóa Radar
    cheatCount++;
    
    // Cập nhật text trên banner nhỏ
    document.getElementById('cheat-count').textContent = cheatCount;
    document.getElementById('warning-banner').classList.remove('hidden');
    document.getElementById('warning-banner').classList.add('block');
    
    if (cheatCount >= MAX_CHEAT) {
        // Tử hình: Thu bài lập tức
        document.getElementById('isCheatingInput').value = 'true';
        clearInterval(timerInterval);
        isSubmitting = true;
        alert('🚨 ĐÌNH CHỈ THI! Bạn đã cố tình vi phạm quy chế quá 3 lần. Hệ thống tự động thu bài và đánh dấu 0 điểm!');
        document.getElementById('examForm').submit();
    } else {
        // Khóa màn hình, hiện bảng thông báo to, bắt click
        document.getElementById('cheat-count-display').textContent = cheatCount;
        document.getElementById('exam-content').style.display = 'none';
        document.getElementById('cheat-warning-screen').style.display = 'flex';
    }
}

// Hàm mở khóa bài thi (được gọi khi bấm nút trên màn hình cảnh báo đỏ)
function resumeExam() {
    let elem = document.documentElement;
    let requestFS = elem.requestFullscreen || elem.webkitRequestFullscreen || elem.msRequestFullscreen;
    
    if (requestFS) {
        let promise = requestFS.call(elem);
        if (promise !== undefined) {
            promise.then(() => {
                // User bấm Allow -> Mở khóa bài thi
                document.getElementById('cheat-warning-screen').style.display = 'none';
                document.getElementById('exam-content').style.display = 'flex';
                // Đợi 1s cho trình duyệt ổn định mới thả cửa cho Radar quét tiếp
                setTimeout(() => { isWarningOpen = false; }, 1000); 
            }).catch(err => {
                // User lại bấm Cancel -> Vẫn nhốt ở màn hình đỏ
                alert('⚠️ BẮT BUỘC phải chọn Allow (Cho phép) Toàn màn hình thì mới được làm bài tiếp!');
            });
        } else {
            // Dự phòng cho trình duyệt cũ
            document.getElementById('cheat-warning-screen').style.display = 'none';
            document.getElementById('exam-content').style.display = 'flex';
            setTimeout(() => { isWarningOpen = false; }, 1000);
        }
    } else {
        // Máy không có Fullscreen
        document.getElementById('cheat-warning-screen').style.display = 'none';
        document.getElementById('exam-content').style.display = 'flex';
        setTimeout(() => { isWarningOpen = false; }, 1000);
    }
}

// ==========================================
// 5. CÁC BẪY SỰ KIỆN (EVENTS)
// ==========================================

// Ngăn bấm chuột phải
document.addEventListener('contextmenu', e => e.preventDefault());

// Bắt sự kiện chuyển Tab hoặc nhấp ra ngoài trình duyệt
window.addEventListener('blur', () => {
    if (examStarted && !isSubmitting && !isWarningOpen) {
        handleCheat();
    }
});

// Khóa phím tắt: F12 (DevTools), Ctrl+C (Copy), Ctrl+P (In)... và phím Esc
document.addEventListener('keydown', e => {
    if (e.key === 'F12') e.preventDefault();
    if (e.ctrlKey && e.shiftKey && ['i', 'I', 'j', 'J', 'c', 'C'].includes(e.key)) e.preventDefault();
    if (e.ctrlKey && ['u', 'U', 'c', 'C', 's', 'S', 'a', 'A', 'p', 'P'].includes(e.key)) e.preventDefault();
    if (e.metaKey && ['c', 'C', 'a', 'A', 'p', 'P'].includes(e.key)) e.preventDefault();
    
    // Nếu bấm phím Esc để tắt Fullscreen -> Bắt lỗi luôn
    if (e.key === 'Escape' && examStarted && !isWarningOpen) {
        e.preventDefault();
        handleCheat();
    }
});
</script>
</body>
</html>