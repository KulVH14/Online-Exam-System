<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Import Câu Hỏi - Exam Online System</title>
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
<body class="bg-theme-2 text-gray-800 h-screen flex overflow-hidden">

    <aside class="w-64 bg-white border-r border-gray-200 flex flex-col shrink-0 hidden md:flex">
        <div class="h-16 flex items-center px-6 border-b border-gray-200">
            <i class='bx bxs-graduation text-theme-1 text-3xl mr-2'></i>
            <span class="text-xl font-bold text-theme-1">FPT Exam</span>
        </div>
        <nav class="flex-1 overflow-y-auto py-4">
            <ul class="space-y-1 px-3">
                <li><a href="${pageContext.request.contextPath}/teacher/exams" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg"><i class='bx bx-file text-xl mr-3'></i><span class="font-medium">Quản lý Đề thi</span></a></li>
                <li><a href="${pageContext.request.contextPath}/teacher/questions" class="flex items-center px-3 py-2.5 text-gray-600 hover:bg-gray-100 hover:text-theme-1 rounded-lg"><i class='bx bx-data text-xl mr-3'></i><span class="font-medium">Ngân hàng câu hỏi</span></a></li>
            </ul>
        </nav>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden">
        <header class="h-16 bg-white border-b border-gray-200 flex items-center px-6 shrink-0">
            <a href="${pageContext.request.contextPath}/teacher/questions" class="mr-4 text-gray-400 hover:text-theme-1 transition-colors"><i class='bx bx-arrow-back text-2xl'></i></a>
            <h1 class="text-lg font-bold text-gray-700">Nhập câu hỏi từ file Word</h1>
        </header>

        <div class="flex-1 overflow-y-auto p-6 flex justify-center items-start pt-10">
            <div class="bg-white w-full max-w-2xl rounded-2xl shadow-sm border border-gray-200 p-8">
                
                <div class="text-center mb-8">
                    <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-blue-50 text-theme-1 mb-4 shadow-sm">
                        <i class='bx bxs-file-doc text-3xl'></i>
                    </div>
                    <h2 class="text-2xl font-bold text-gray-800">Tải lên file Word (.docx)</h2>
                    <p class="text-gray-500 text-sm mt-2">Hệ thống sẽ tự động nhận diện và trích xuất câu hỏi vào ngân hàng</p>
                </div>

                <% if (request.getAttribute("message") != null) { %>
                    <div class="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-xl text-sm mb-6 flex items-center shadow-sm">
                        <i class='bx bx-check-circle text-xl mr-2'></i> <%= request.getAttribute("message") %>
                    </div>
                <% } %>
                <% if (request.getAttribute("error") != null) { %>
                    <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl text-sm mb-6 flex items-center shadow-sm">
                        <i class='bx bx-error text-xl mr-2'></i> <%= request.getAttribute("error") %>
                    </div>
                <% } %>

                <form action="${pageContext.request.contextPath}/teacher/import/upload" method="POST" enctype="multipart/form-data">
                    
                    <label class="flex justify-center w-full h-48 px-4 transition bg-white border-2 border-gray-300 border-dashed rounded-xl appearance-none cursor-pointer hover:border-theme-1 hover:bg-blue-50 focus:outline-none mb-6">
                        <span class="flex flex-col items-center justify-center space-y-2">
                            <i class='bx bx-cloud-upload text-5xl text-gray-400'></i>
                            <span class="font-medium text-gray-600">Nhấn để chọn file Word</span>
                            <span class="text-xs text-gray-500">Chỉ hỗ trợ file .docx định dạng Pandoc</span>
                        </span>
                        <input type="file" name="file" accept=".docx" required class="hidden" onchange="document.getElementById('fileName').innerText = this.files[0].name;">
                    </label>
                    <p id="fileName" class="text-center text-sm font-medium text-theme-1 mb-6"></p>

                    <div class="bg-gray-50 border border-gray-200 p-4 rounded-xl text-sm text-gray-600 mb-8 font-mono">
    <p class="font-bold text-gray-700 mb-2 font-sans"><i class='bx bx-info-circle'></i> Lưu ý Format tài liệu Word chuẩn hóa:</p>
    <b>Câu 1. </b> Nội dung câu hỏi...<br>
    <u><b>A.</b></u>  Lựa chọn A<i>(Gạch chân đáp án đúng)</i><br>
    <b>B.</b> Lựa chọn B<br>
    <b>C.</b> Lựa chọn C<br>
    <b>D.</b> Lựa chọn D<br>
    <b>Lời giải</b><br>
    Chọn A. [phần giải thích nằm ở đây]<br>
    <p class="text-xs text-blue-600 mt-2 font-sans italic"><b>Chú ý</b>: Hệ thống hỗ trợ nhận diện đáp án đúng qua việc <b>Gạch chân</b> đáp án hoặc ghi <b>Chọn A/B/C/D</b> dưới phần Lời giải.</p>
</div>

                    <button type="submit" class="w-full py-3 px-4 bg-theme-1 hover:bg-blue-800 text-white font-bold rounded-xl shadow-md transition-colors flex items-center justify-center">
                        <i class='bx bx-upload mr-2 text-xl'></i> Bắt đầu Import
                    </button>
                </form>
            </div>
        </div>
    </main>
</body>
</html>