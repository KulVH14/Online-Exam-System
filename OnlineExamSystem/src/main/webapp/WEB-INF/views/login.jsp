<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Exam Online System</title>
    
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">
    
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: { colors: { theme: { 1: '#1C3FAA', 2: '#F1F5F8' } } },
                fontFamily: { roboto: ['Roboto', 'sans-serif'] }
            }
        }
    </script>
    
    <script src="https://accounts.google.com/gsi/client" async defer></script>
    
    <style>body { font-family: 'Roboto', sans-serif; }</style>
</head>
<body class="bg-theme-2 min-h-screen flex items-center justify-center p-4">

    <div class="bg-white w-full max-w-md rounded-2xl shadow-xl overflow-hidden border border-gray-100 relative">
        <div class="absolute top-0 right-0 -mt-4 -mr-4 w-24 h-24 bg-gradient-to-br from-blue-400 to-theme-1 rounded-full opacity-20 blur-2xl"></div>
        <div class="absolute bottom-0 left-0 -mb-4 -ml-4 w-24 h-24 bg-gradient-to-tr from-blue-400 to-theme-1 rounded-full opacity-20 blur-2xl"></div>

        <div class="px-8 pt-10 pb-8 relative z-10">
            <div class="text-center mb-8">
                <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-blue-50 text-theme-1 mb-4 shadow-sm border border-blue-100">
                    <i class='bx bxs-graduation text-4xl'></i>
                </div>
                <h2 class="text-2xl font-bold text-gray-800">Exam Online System</h2>
                <p class="text-sm text-gray-500 mt-1">Hệ thống thi trắc nghiệm trực tuyến</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="bg-red-50 border-l-4 border-red-500 text-red-700 p-3 rounded text-sm mb-6 flex items-center shadow-sm">
                    <i class='bx bx-error-circle text-lg mr-2'></i> ${error}
                </div>
            <% } %>

            <form method="POST" action="${pageContext.request.contextPath}/login" class="space-y-5">
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Tài khoản</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class='bx bx-user text-gray-400 text-lg'></i>
                        </div>
                        <input type="text" name="username" placeholder="Nhập username..." required 
                               class="w-full pl-10 pr-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-theme-1 focus:border-theme-1 outline-none transition-all text-sm">
                    </div>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Mật khẩu</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class='bx bx-lock-alt text-gray-400 text-lg'></i>
                        </div>
                        <input type="password" name="password" placeholder="••••••••" required 
                               class="w-full pl-10 pr-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-theme-1 focus:border-theme-1 outline-none transition-all text-sm">
                    </div>
                </div>
                
                <button type="submit" class="w-full py-3 px-4 bg-theme-1 hover:bg-blue-800 text-white font-bold rounded-xl shadow-md transition-transform transform hover:-translate-y-0.5 flex items-center justify-center mt-2">
                    Đăng nhập <i class='bx bx-right-arrow-alt ml-2 text-xl'></i>
                </button>
            </form>

            <div class="mt-6 flex items-center justify-between">
                <span class="border-b w-1/5 lg:w-1/4"></span>
                <span class="text-xs text-center text-gray-500 uppercase font-medium">Hoặc đăng nhập bằng</span>
                <span class="border-b w-1/5 lg:w-1/4"></span>
            </div>

            <div class="mt-6 flex justify-center">
                <div id="g_id_onload"
                     data-client_id="896993601593-hmn89qo1oj3slrmi10s4cqkj0q7tmi14.apps.googleusercontent.com"
                     data-context="signin"
                     data-ux_mode="popup"
                     data-login_uri="http://localhost:8081${pageContext.request.contextPath}/oauth2/google"
                     data-auto_prompt="false">
                </div>
                <div class="g_id_signin"
                     data-type="standard"
                     data-shape="rectangular"
                     data-theme="outline"
                     data-text="signin_with"
                     data-size="large"
                     data-logo_alignment="left">
                </div>
            </div>
            
        </div>
        
        <div class="bg-gray-50 py-4 text-center border-t border-gray-100">
            <p class="text-xs text-gray-400">Copyright by KulVH_FPT University &copy; 2026</p>
        </div>
    </div>

</body>
</html>