<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Cấu hình In Đề - Exam Online System</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        .preview-paper { box-shadow: 0 0 15px rgba(0,0,0,0.1); font-family: 'Times New Roman', serif; }
    </style>
</head>
<body class="bg-gray-100 p-6 flex justify-center items-start min-h-screen">

    <div class="max-w-6xl w-full grid grid-cols-1 lg:grid-cols-12 gap-6">
        
        <div class="lg:col-span-4 bg-white p-6 rounded-xl shadow-sm border border-gray-200 h-fit">
            <h2 class="text-xl font-bold text-gray-800 mb-6 flex items-center">
                <i class='bx bx-printer mr-2 text-blue-600'></i> Cấu hình bản in
            </h2>
            
            <form action="${pageContext.request.contextPath}/teacher/exams/export" method="POST">
                <input type="hidden" name="examId" value="${exam.examId}">
                
                <div class="space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Trường / Tên Giáo Viên</label>
                        <input type="text" id="schoolName" name="schoolName" value="${currentUser.fullName}" required oninput="updatePreview()" class="w-full px-3 py-2 border rounded focus:ring-2 focus:ring-blue-500 outline-none text-sm">
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Tên Đề / Kỳ thi</label>
                        <input type="text" id="examTitle" name="examTitle" value="ĐỀ KHẢO SÁT CHẤT LƯỢNG MÔN TOÁN" required oninput="updatePreview()" class="w-full px-3 py-2 border rounded focus:ring-2 focus:ring-blue-500 outline-none text-sm">
                    </div>
                    <div class="grid grid-cols-2 gap-4">
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">Ngày thi</label>
                            <input type="text" id="examDate" name="examDate" value="01/03/2026" required oninput="updatePreview()" class="w-full px-3 py-2 border rounded outline-none text-sm">
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">Mã Đề</label>
                            <input type="text" id="examCode" name="examCode" value="123" required oninput="updatePreview()" class="w-full px-3 py-2 border rounded outline-none text-sm">
                        </div>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Thời gian làm bài (Phút)</label>
                        <input type="number" id="durationMin" name="durationMin" value="${exam.durationMin}" required oninput="updatePreview()" class="w-full px-3 py-2 border rounded outline-none text-sm">
                    </div>
                </div>

                <div class="mt-8 flex gap-3">
                    <a href="${pageContext.request.contextPath}/teacher/exams" class="px-4 py-2 border rounded text-gray-600 hover:bg-gray-50 flex-1 text-center font-medium">Hủy</a>
                    <button type="submit" class="px-4 py-2 bg-red-600 text-white rounded hover:bg-red-700 flex-1 flex items-center justify-center font-medium">
                        <i class='bx bxs-file-pdf mr-1'></i> Xuất PDF
                    </button>
                </div>
            </form>
        </div>

        <div class="lg:col-span-8 bg-white p-10 rounded-sm preview-paper h-[800px] overflow-hidden relative">
            
            <div class="flex justify-between items-start text-center">
                <div class="w-5/12">
                    <div id="pvSchool" class="font-bold text-lg uppercase text-blue-500">VŨ HỒNG QUÂN</div>
                    <div class="w-32 h-px bg-blue-500 mx-auto my-1"></div>
                    <div class="font-bold text-lg text-blue-500">ĐỀ THI CHÍNH THỨC</div>
                    <div class="italic text-blue-500">(Đề thi có 3 trang)</div>
                </div>
                <div class="w-7/12">
                    <div id="pvTitle" class="font-bold text-lg uppercase text-blue-500">ĐỀ KHẢO SÁT CHẤT LƯỢNG MÔN TOÁN</div>
                    <div id="pvDate" class="text-blue-500">Ngày khảo sát: 01/03/2026</div>
                    <div id="pvDuration" class="italic text-blue-500">Thời gian làm bài: 45 phút (Không kể thời gian giao đề)</div>
                </div>
            </div>

            <div class="mt-6 flex justify-between items-end text-blue-500 font-bold">
                <div class="w-2/3">
                    <div class="mb-2 flex"><span class="w-32">Họ tên thí sinh:</span> <span class="flex-1 border-b border-dotted border-blue-500"></span></div>
                    <div class="flex"><span class="w-32">Số báo danh:</span> <span class="flex-1 border-b border-dotted border-blue-500"></span></div>
                </div>
                <div class="border border-blue-500 p-2 font-bold w-32 text-center" id="pvCode">Mã đề thi: 123</div>
            </div>

            <hr class="border-t border-blue-500 my-6">

            <div class="text-black">
                <p><b>Câu 1:</b> Đây là phần mô phỏng câu hỏi đầu tiên của bạn để xem trước Layout chia cột đáp án.</p>
                <div class="grid grid-cols-2 gap-4 mt-2">
                    <div><b>A.</b> Đáp án A</div>
                    <div><b>B.</b> Đáp án B</div>
                    <div><b>C.</b> Đáp án C</div>
                    <div><b>D.</b> Đáp án D</div>
                </div>
            </div>
            
            <div class="absolute bottom-4 left-0 right-0 text-center text-xs text-gray-400 font-sans">
                * Đây chỉ là bản xem trước HTML. PDF thực tế sẽ do LaTeX biên dịch với độ sắc nét tuyệt đối.
            </div>
        </div>
    </div>

    <script>
        function updatePreview() {
            document.getElementById('pvSchool').innerText = document.getElementById('schoolName').value || 'TRƯỜNG / GIÁO VIÊN';
            document.getElementById('pvTitle').innerText = document.getElementById('examTitle').value || 'KỲ THI';
            document.getElementById('pvDate').innerText = 'Ngày khảo sát: ' + document.getElementById('examDate').value;
            document.getElementById('pvDuration').innerText = 'Thời gian làm bài: ' + document.getElementById('durationMin').value + ' phút (Không kể thời gian giao đề)';
            document.getElementById('pvCode').innerText = 'Mã đề thi: ' + document.getElementById('examCode').value;
        }
        updatePreview(); // Chạy lần đầu
    </script>
</body>
</html>