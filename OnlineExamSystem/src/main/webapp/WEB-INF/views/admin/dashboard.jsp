<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Exam Online System</title>
    
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8', 3: '#2e51bb', 5: '#dee7ef' } },
                    fontFamily: { roboto: ['Roboto', 'sans-serif'] }
                }
            }
        }
    </script>
    <style>
        body { font-family: 'Roboto', sans-serif; }
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: #f1f1f1; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }
    </style>
</head>
<body class="bg-theme-2 text-gray-800 h-screen flex overflow-hidden">

    <aside class="w-64 bg-gray-900 text-white flex flex-col shrink-0 transition-all duration-300">
        <div class="h-16 flex items-center px-6 border-b border-gray-800">
            <i class='bx bxs-shield-alt-2 text-blue-400 text-3xl mr-2'></i>
            <span class="text-xl font-bold tracking-wider">ADMIN PORTAL</span>
        </div>
        <nav class="flex-1 overflow-y-auto py-6">
            <ul class="space-y-2 px-3">
                <li>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="flex items-center px-4 py-3 bg-blue-600 text-white rounded-xl shadow-lg">
                        <i class='bx bx-group text-xl mr-3'></i>
                        <span class="font-medium">Quản lý Người dùng</span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/admin/classes" class="flex items-center px-4 py-3 text-gray-300 hover:bg-gray-800 hover:text-white rounded-xl transition-colors">
                        <i class='bx bx-chalkboard text-xl mr-3'></i> 
                        <span class="font-medium">Quản lý Lớp học</span>
                    </a>
                </li>
            </ul>
        </nav>
        <div class="p-4 border-t border-gray-800">
            <div class="flex items-center text-sm text-gray-400">
                <i class='bx bx-user-circle text-2xl mr-2'></i>
                <span>Xin chào, ${currentUser.fullName}!</span>
            </div>
        </div>
    </aside>

    <main class="flex-1 flex flex-col h-screen overflow-hidden relative">
        <header class="h-16 bg-white border-b border-theme-5 flex items-center justify-between px-6 shrink-0 z-10 shadow-sm">
            <h1 class="text-xl font-bold text-gray-800">Danh sách Tài khoản Hệ thống</h1>
            
            <div class="flex items-center gap-4">
                <a href="${pageContext.request.contextPath}/profile/change-password" class="text-sm font-medium text-gray-600 hover:text-theme-1">
                    <i class='bx bx-lock-alt text-lg mr-1'></i> Đổi mật khẩu
                </a>
                <div class="h-6 w-px bg-gray-300"></div>
                <a href="${pageContext.request.contextPath}/logout" class="flex items-center text-sm font-medium text-red-600 hover:text-red-700 bg-red-50 hover:bg-red-100 px-4 py-2 rounded-lg transition-colors">
                    <i class='bx bx-log-out text-lg mr-2'></i> Đăng xuất
                </a>
            </div>
        </header>

        <div class="flex-1 overflow-y-auto p-6">
            <div class="flex justify-between items-center mb-6">
                <div class="relative w-80">
                    <i class='bx bx-search absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 text-lg'></i>
                    <input type="text" placeholder="Tìm kiếm tài khoản..." class="w-full pl-10 pr-4 py-2 border border-theme-5 rounded-lg focus:outline-none focus:ring-2 focus:ring-theme-1 text-sm shadow-sm">
                </div>
                <button onclick="openModal('addModal')" class="flex items-center px-5 py-2.5 bg-theme-1 hover:bg-theme-3 text-white text-sm font-bold rounded-lg shadow-md transition-transform transform hover:-translate-y-0.5">
                    <i class='bx bx-user-plus mr-2 text-lg'></i> Cấp tài khoản mới
                </button>
            </div>

            <div class="bg-white rounded-xl shadow-sm border border-theme-5 overflow-hidden">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-gray-50 border-b border-theme-5 text-xs uppercase tracking-wider text-gray-500">
                            <th class="px-6 py-4 font-medium w-16 text-center">ID</th>
                            <th class="px-6 py-4 font-medium">Họ và Tên</th>
                            <th class="px-6 py-4 font-medium">Tên đăng nhập</th>
                            <th class="px-6 py-4 font-medium">Email</th>
                            <th class="px-6 py-4 font-medium text-center">Vai trò</th>
                            <th class="px-6 py-4 font-medium text-right">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100">
                        <c:forEach var="u" items="${users}">
                            <tr class="hover:bg-blue-50/30 transition-colors">
                                <td class="px-6 py-4 text-center text-sm font-bold text-gray-500">#${u.userId}</td>
                                <td class="px-6 py-4 font-medium text-gray-900">${u.fullName}</td>
                                <td class="px-6 py-4 text-sm text-gray-600 font-mono bg-gray-50 rounded px-2 inline-block mt-3">${u.username}</td>
                                <td class="px-6 py-4 text-sm text-gray-600">${u.email}</td>
                                <td class="px-6 py-4 text-center">
                                    <c:choose>
                                        <c:when test="${u.role == 'Admin'}">
                                            <span class="px-3 py-1 bg-red-100 text-red-700 text-xs font-bold rounded-full border border-red-200"><i class='bx bx-shield-quarter mr-1'></i> Quản trị</span>
                                        </c:when>
                                        <c:when test="${u.role == 'Teacher'}">
                                            <span class="px-3 py-1 bg-blue-100 text-blue-700 text-xs font-bold rounded-full border border-blue-200"><i class='bx bx-chalkboard mr-1'></i> Giáo viên</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="px-3 py-1 bg-green-100 text-green-700 text-xs font-bold rounded-full border border-green-200"><i class='bx bx-book-reader mr-1'></i> Học sinh</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="px-6 py-4 text-right whitespace-nowrap">
                                    <button onclick="openEditModal(${u.userId}, '${u.fullName}', '${u.email}', '${u.role}')" class="p-2 text-yellow-600 hover:bg-yellow-50 rounded-lg transition-colors" title="Chỉnh sửa/Phân quyền">
                                        <i class='bx bx-edit text-xl'></i>
                                    </button>
                                    
                                    <a href="${pageContext.request.contextPath}/admin/users/reset-password/${u.userId}" 
                                       onclick="return confirm('Bạn có chắc muốn Reset mật khẩu tài khoản của [${u.fullName}] về mặc định (123456)?')" 
                                       class="p-2 text-blue-500 hover:bg-blue-50 rounded-lg transition-colors ml-1" title="Khôi phục mật khẩu (123456)">
                                        <i class='bx bx-key text-xl'></i>
                                    </a>

                                    <c:if test="${u.role != 'Admin'}">
                                        <a href="${pageContext.request.contextPath}/admin/users/delete/${u.userId}" onclick="return confirm('Trảm user này? Mọi dữ liệu liên quan sẽ bị xóa sạch!')" class="p-2 text-red-500 hover:bg-red-50 rounded-lg transition-colors ml-1" title="Xóa tài khoản">
                                            <i class='bx bx-trash text-xl'></i>
                                        </a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <div id="addModal" class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center hidden">
        <div class="bg-white rounded-2xl w-full max-w-md shadow-2xl overflow-hidden transform transition-all">
            <div class="bg-theme-1 px-6 py-4 flex justify-between items-center text-white">
                <h3 class="font-bold text-lg"><i class='bx bx-user-plus mr-2'></i> Cấp tài khoản mới</h3>
                <button onclick="closeModal('addModal')" class="hover:text-gray-200 text-2xl"><i class='bx bx-x'></i></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/users/add" method="POST" class="p-6 space-y-4">
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Tên đăng nhập <span class="text-red-500">*</span></label>
                    <input type="text" name="username" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                </div>
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Họ và Tên <span class="text-red-500">*</span></label>
                    <input type="text" name="fullName" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                </div>
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Email <span class="text-red-500">*</span></label>
                    <input type="email" name="email" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm">
                </div>
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Phân quyền <span class="text-red-500">*</span></label>
                    <select name="role" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-theme-1 outline-none text-sm bg-white">
                        <option value="Student">Học sinh</option>
                        <option value="Teacher">Giáo viên</option>
                        <option value="Admin">Admin Quản trị</option>
                    </select>
                </div>
                <div class="bg-blue-50 text-blue-800 text-xs p-3 rounded-lg flex items-start border border-blue-100">
                    <i class='bx bx-info-circle text-lg mr-2 mt-0.5'></i> Mật khẩu mặc định cho tài khoản mới sẽ là <b>123456</b>.
                </div>
                <div class="pt-2 flex justify-end gap-3">
                    <button type="button" onclick="closeModal('addModal')" class="px-5 py-2 bg-gray-100 text-gray-700 font-bold rounded-lg hover:bg-gray-200 transition-colors">Hủy</button>
                    <button type="submit" class="px-5 py-2 bg-theme-1 text-white font-bold rounded-lg hover:bg-blue-800 shadow-md transition-colors">Tạo tài khoản</button>
                </div>
            </form>
        </div>
    </div>

    <div id="editModal" class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center hidden">
        <div class="bg-white rounded-2xl w-full max-w-md shadow-2xl overflow-hidden transform transition-all">
            <div class="bg-yellow-500 px-6 py-4 flex justify-between items-center text-white">
                <h3 class="font-bold text-lg"><i class='bx bx-edit mr-2'></i> Cập nhật / Phân quyền</h3>
                <button onclick="closeModal('editModal')" class="hover:text-yellow-100 text-2xl"><i class='bx bx-x'></i></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/users/edit" method="POST" class="p-6 space-y-4">
                <input type="hidden" name="userId" id="editUserId">
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Họ và Tên</label>
                    <input type="text" name="fullName" id="editFullName" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-yellow-500 outline-none text-sm">
                </div>
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Email</label>
                    <input type="email" name="email" id="editEmail" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-yellow-500 outline-none text-sm">
                </div>
                <div>
                    <label class="block text-sm font-bold text-gray-700 mb-1">Phân quyền</label>
                    <select name="role" id="editRole" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-yellow-500 outline-none text-sm bg-white">
                        <option value="Student">Học sinh</option>
                        <option value="Teacher">Giáo viên</option>
                        <option value="Admin">Admin Quản trị</option>
                    </select>
                </div>
                <div class="pt-4 flex justify-end gap-3">
                    <button type="button" onclick="closeModal('editModal')" class="px-5 py-2 bg-gray-100 text-gray-700 font-bold rounded-lg hover:bg-gray-200 transition-colors">Hủy</button>
                    <button type="submit" class="px-5 py-2 bg-yellow-500 text-white font-bold rounded-lg hover:bg-yellow-600 shadow-md transition-colors">Lưu thay đổi</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function openModal(modalId) {
            document.getElementById(modalId).classList.remove('hidden');
        }
        function closeModal(modalId) {
            document.getElementById(modalId).classList.add('hidden');
        }
        function openEditModal(id, name, email, role) {
            document.getElementById('editUserId').value = id;
            document.getElementById('editFullName').value = name;
            document.getElementById('editEmail').value = email;
            document.getElementById('editRole').value = role;
            openModal('editModal');
        }
    </script>
</body>
</html>