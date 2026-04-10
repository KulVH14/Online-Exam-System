<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Lớp học - Exam Online System_Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { theme: { extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } }, fontFamily: { roboto: ['Roboto', 'sans-serif'] } } }
    </script>
    <style>body { font-family: 'Roboto', sans-serif; }</style>
</head>
<body class="bg-theme-2 text-gray-800 h-screen flex overflow-hidden">

    <aside class="w-64 bg-gray-900 text-white flex flex-col shrink-0">
        <div class="h-16 flex items-center px-6 border-b border-gray-800">
            <i class='bx bxs-shield-alt-2 text-blue-400 text-3xl mr-2'></i>
            <span class="text-xl font-bold tracking-wider">ADMIN PORTAL</span>
        </div>
        <nav class="flex-1 overflow-y-auto py-6">
            <ul class="space-y-2 px-3">
                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="flex items-center px-4 py-3 text-gray-300 hover:bg-gray-800 hover:text-white rounded-xl transition-colors">
                        <i class='bx bx-group text-xl mr-3'></i> <span class="font-medium">Quản lý Người dùng</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/admin/classes" class="flex items-center px-4 py-3 bg-blue-600 text-white rounded-xl shadow-lg">
                        <i class='bx bx-chalkboard text-xl mr-3'></i> <span class="font-medium">Quản lý Lớp học</span>
                    </a>
                </li>
            </ul>
        </nav>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden relative">
        <header class="h-16 bg-white border-b border-theme-5 flex items-center justify-between px-6 shrink-0 z-10 shadow-sm">
            <h1 class="text-xl font-bold text-gray-800">Cấu trúc Lớp & Giáo viên</h1>
            <a href="${pageContext.request.contextPath}/logout" class="flex items-center text-sm font-medium text-red-600 hover:bg-red-50 px-4 py-2 rounded-lg transition-colors">
                <i class='bx bx-log-out text-lg mr-2'></i> Đăng xuất
            </a>
        </header>

        <div class="flex-1 overflow-y-auto p-6">
            <div class="flex justify-between items-center mb-6">
                <div class="relative w-80">
                    <i class='bx bx-search absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 text-lg'></i>
                    <input type="text" placeholder="Tìm kiếm lớp học..." class="w-full pl-10 pr-4 py-2 border border-theme-5 rounded-lg focus:outline-none focus:ring-2 focus:ring-theme-1 text-sm shadow-sm">
                </div>
                <button onclick="openClassModal(0, '', 0)" class="flex items-center px-5 py-2.5 bg-theme-1 hover:bg-blue-800 text-white text-sm font-bold rounded-lg shadow-md transition-transform transform hover:-translate-y-0.5">
                    <i class='bx bx-plus-circle mr-2 text-lg'></i> Tạo Lớp Mới
                </button>
            </div>

            <div class="bg-white rounded-xl shadow-sm border border-theme-5 overflow-hidden">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-gray-50 border-b border-theme-5 text-xs uppercase tracking-wider text-gray-500">
                            <th class="px-6 py-4 font-medium w-24 text-center">Mã Lớp</th>
                            <th class="px-6 py-4 font-medium">Tên Lớp Học</th>
                            <th class="px-6 py-4 font-medium">Giáo Viên Phụ Trách</th>
                            <th class="px-6 py-4 font-medium text-right w-40">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100">
                        <c:forEach var="c" items="${classes}">
                            <tr class="hover:bg-blue-50/30 transition-colors group">
                                <td class="px-6 py-4 text-center font-mono font-bold text-theme-1 bg-blue-50/50">${c.classId}</td>
                                <td class="px-6 py-4 font-bold text-gray-900 text-lg">${c.className}</td>
                                <td class="px-6 py-4">
                                    <c:choose>
                                        <c:when test="${not empty c.teacherName}">
                                            <span class="inline-flex items-center px-3 py-1 bg-green-50 text-green-700 font-medium rounded-full border border-green-200">
                                                <i class='bx bx-user-pin mr-1.5'></i> ${c.teacherName}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="inline-flex items-center px-3 py-1 bg-gray-100 text-gray-500 font-medium rounded-full border border-gray-200">
                                                <i class='bx bx-x-circle mr-1.5'></i> Chưa phân công
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="px-6 py-4 text-right">
                                    <button onclick="openAddStudentModal(${c.classId}, '${c.className}')" class="p-2 text-green-600 hover:bg-green-50 rounded-lg transition-colors" title="Thêm học sinh vào lớp">
                                        <i class='bx bx-user-plus text-xl'></i>
                                    </button>
                                    <button onclick="openViewStudentsModal(${c.classId}, '${c.className}')" class="p-2 text-indigo-600 hover:bg-indigo-50 rounded-lg transition-colors ml-1" title="Xem danh sách học sinh">
                                        <i class='bx bx-list-ul text-xl'></i>
                                    </button>
                                    <button onclick="openClassModal(${c.classId}, '${c.className}', ${c.teacherId})" class="p-2 text-yellow-600 hover:bg-yellow-50 rounded-lg transition-colors ml-1" title="Sửa/Phân công giáo viên">
                                        <i class='bx bx-edit text-xl'></i>
                                    </button>
                                    <a href="${pageContext.request.contextPath}/admin/classes/delete/${c.classId}" onclick="return confirm('Bạn có chắc muốn xóa lớp này?')" class="p-2 text-red-500 hover:bg-red-50 rounded-lg transition-colors ml-1" title="Xóa Lớp">
                                        <i class='bx bx-trash text-xl'></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <div id="classModal" class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center hidden">
        <div class="bg-white rounded-2xl w-full max-w-md shadow-2xl overflow-hidden transform transition-all">
            <div class="bg-theme-1 px-6 py-4 flex justify-between items-center text-white" id="classModalHeader">
                <h3 class="font-bold text-lg" id="classModalTitle"><i class='bx bx-chalkboard mr-2'></i> Thông tin Lớp học</h3>
                <button type="button" onclick="closeModal('classModal')" class="hover:text-gray-200 text-2xl"><i class='bx bx-x'></i></button>
            </div>
            <form id="classForm" action="${pageContext.request.contextPath}/admin/classes/add" method="POST" class="p-6 space-y-5">
                <input type="hidden" name="classId" id="modalClassId">
                
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Tên Lớp (VD: 12A1) <span class="text-red-500">*</span></label>
                    <input type="text" name="className" id="modalClassName" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-base">
                </div>
                
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Phân công Giáo viên <span class="text-gray-400 font-normal">(Tùy chọn)</span></label>
                    <select name="teacherId" id="modalTeacherId" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm bg-white">
                        <option value="0">-- Chưa phân công --</option>
                        <c:forEach var="t" items="${teachers}">
                            <option value="${t.userId}">${t.fullName} (${t.email})</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="pt-4 flex justify-end gap-3 border-t border-gray-100">
                    <button type="button" onclick="closeModal('classModal')" class="px-5 py-2 bg-gray-100 text-gray-700 font-bold rounded-lg hover:bg-gray-200 transition-colors">Hủy</button>
                    <button type="submit" class="px-5 py-2 bg-theme-1 text-white font-bold rounded-lg shadow-md transition-colors" id="btnSubmitClass">Lưu thông tin</button>
                </div>
            </form>
        </div>
    </div>

    <div id="addStudentModal" class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center hidden">
        <!-- ... existing addStudentModal content ... -->
        <div class="bg-white rounded-2xl w-full max-w-md shadow-2xl overflow-hidden transform transition-all">
            <div class="bg-green-600 px-6 py-4 flex justify-between items-center text-white">
                <h3 class="font-bold text-lg"><i class='bx bx-user-plus mr-2'></i> Thêm Học sinh vào lớp</h3>
                <button type="button" onclick="closeModal('addStudentModal')" class="hover:text-green-100 text-2xl"><i class='bx bx-x'></i></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/classes/add-student" method="POST" class="p-6 space-y-5">
                <input type="hidden" name="classId" id="studentModalClassId">
                
                <div class="bg-green-50 p-3 rounded-lg border border-green-100 mb-4">
                    <p class="text-sm text-green-800">Đang thêm học sinh vào lớp: <strong id="studentModalClassName" class="text-lg ml-1 text-green-900"></strong></p>
                </div>

                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Chọn Học sinh <span class="text-red-500">*</span></label>
                    <select name="studentId" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 outline-none text-sm bg-white">
                        <option value="">-- Chọn học sinh cần thêm --</option>
                        <c:forEach var="s" items="${students}">
                            <option value="${s.userId}">${s.fullName} (${s.username})</option>
                        </c:forEach>
                    </select>
                    <p class="text-xs text-gray-500 mt-2"><i class='bx bx-info-circle'></i> Nếu danh sách trống, hãy kiểm tra lại tài khoản Học sinh đã được cấp chưa.</p>
                </div>

                <div class="pt-4 flex justify-end gap-3 border-t border-gray-100">
                    <button type="button" onclick="closeModal('addStudentModal')" class="px-5 py-2 bg-gray-100 text-gray-700 font-bold rounded-lg hover:bg-gray-200 transition-colors">Hủy</button>
                    <button type="submit" class="px-5 py-2 bg-green-600 hover:bg-green-700 text-white font-bold rounded-lg shadow-md transition-colors">Thêm vào lớp</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Modal Xem Danh sách Học sinh -->
    <div id="viewStudentsModal" class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center hidden">
        <div class="bg-white rounded-2xl w-full max-w-2xl shadow-2xl overflow-hidden transform transition-all">
            <div class="bg-indigo-600 px-6 py-4 flex justify-between items-center text-white">
                <h3 class="font-bold text-lg"><i class='bx bx-list-ul mr-2'></i> Danh sách Học sinh: <span id="viewStudentsClassName"></span></h3>
                <button type="button" onclick="closeModal('viewStudentsModal')" class="hover:text-indigo-100 text-2xl"><i class='bx bx-x'></i></button>
            </div>
            <div class="p-6">
                <div class="max-h-[400px] overflow-y-auto">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="bg-gray-50 border-b border-gray-200 text-xs uppercase tracking-wider text-gray-500">
                                <th class="px-4 py-3 font-medium">Họ và Tên</th>
                                <th class="px-4 py-3 font-medium">Tên đăng nhập</th>
                                <th class="px-4 py-3 font-medium text-right">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody id="studentListBody" class="divide-y divide-gray-100">
                            <!-- JS render content here -->
                        </tbody>
                    </table>
                    <div id="noStudentMsg" class="hidden py-10 text-center text-gray-500">
                        <i class='bx bx-user-x text-5xl mb-2 block'></i>
                        Lớp học này chưa có học sinh nào.
                    </div>
                </div>
                <div class="pt-4 flex justify-end border-t border-gray-100 mt-4">
                    <button type="button" onclick="closeModal('viewStudentsModal')" class="px-5 py-2 bg-gray-100 text-gray-700 font-bold rounded-lg hover:bg-gray-200 transition-colors">Đóng</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Mở modal Thêm/Sửa Lớp
        function openClassModal(classId, className, teacherId) {
            document.getElementById('classModal').classList.remove('hidden');
            const form = document.getElementById('classForm');
            
            if (classId > 0) {
                document.getElementById('classModalTitle').innerHTML = "<i class='bx bx-edit mr-2'></i> Cập nhật Lớp học";
                document.getElementById('classModalHeader').className = "bg-yellow-500 px-6 py-4 flex justify-between items-center text-white";
                document.getElementById('btnSubmitClass').className = "px-5 py-2 bg-yellow-500 hover:bg-yellow-600 text-white font-bold rounded-lg shadow-md transition-colors";
                form.action = "${pageContext.request.contextPath}/admin/classes/edit";
                
                document.getElementById('modalClassId').value = classId;
                document.getElementById('modalClassName').value = className;
                document.getElementById('modalTeacherId').value = teacherId || 0;
            } else {
                document.getElementById('classModalTitle').innerHTML = "<i class='bx bx-plus-circle mr-2'></i> Tạo Lớp học mới";
                document.getElementById('classModalHeader').className = "bg-theme-1 px-6 py-4 flex justify-between items-center text-white";
                document.getElementById('btnSubmitClass').className = "px-5 py-2 bg-theme-1 hover:bg-blue-800 text-white font-bold rounded-lg shadow-md transition-colors";
                form.action = "${pageContext.request.contextPath}/admin/classes/add";
                
                document.getElementById('modalClassId').value = "";
                document.getElementById('modalClassName').value = "";
                document.getElementById('modalTeacherId').value = "0";
            }
        }

        // Mở modal Thêm Học Sinh
        function openAddStudentModal(classId, className) {
            document.getElementById('addStudentModal').classList.remove('hidden');
            document.getElementById('studentModalClassId').value = classId;
            document.getElementById('studentModalClassName').innerText = className;
        }

        // Mở modal Xem Danh sách Học sinh
        async function openViewStudentsModal(classId, className) {
            document.getElementById('viewStudentsModal').classList.remove('hidden');
            document.getElementById('viewStudentsClassName').innerText = className;
            const tbody = document.getElementById('studentListBody');
            const msg = document.getElementById('noStudentMsg');
            
            tbody.innerHTML = '<tr><td colspan="3" class="text-center py-4 text-gray-400">Đang tải...</td></tr>';
            msg.classList.add('hidden');

            try {
                const response = await fetch(`${pageContext.request.contextPath}/admin/classes/students-json/\${classId}`);
                const students = await response.json();
                
                if (!students || students.length === 0) {
                    tbody.innerHTML = '';
                    msg.classList.remove('hidden');
                } else {
                    tbody.innerHTML = students.map(s => `
                        <tr class="hover:bg-gray-50 transition-colors">
                            <td class="px-4 py-3 font-medium text-gray-900">\${s.fullName}</td>
                            <td class="px-4 py-3 text-sm text-gray-600">\${s.username}</td>
                            <td class="px-4 py-3 text-right">
                                <form action="${pageContext.request.contextPath}/admin/classes/remove-student" method="POST" class="inline" onsubmit="return confirm('Xóa học sinh này khỏi lớp?')">
                                    <input type="hidden" name="classId" value="\${classId}">
                                    <input type="hidden" name="studentId" value="\${s.userId}">
                                    <button type="submit" class="p-1.5 text-red-500 hover:bg-red-50 rounded transition-colors" title="Xóa khỏi lớp">
                                        <i class='bx bx-user-minus text-xl'></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    `).join('');
                }
            } catch (error) {
                tbody.innerHTML = '<tr><td colspan="3" class="text-center py-4 text-red-500">Lỗi khi tải dữ liệu!</td></tr>';
            }
        }

        // Đóng modal chung
        function closeModal(modalId) {
            document.getElementById(modalId).classList.add('hidden');
        }
    </script>
</body>
</html>