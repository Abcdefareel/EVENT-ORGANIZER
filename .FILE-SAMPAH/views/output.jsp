<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id" class="h-full">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hasil Form - Javark</title>
    
    <link href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.3.0/flowbite.min.css" rel="stylesheet" />
    <script src="https://cdn.tailwindcss.com"></script>
    
    <script src="https://unpkg.com/lucide@latest"></script>

    <script>
        tailwind.config = {
            darkMode: 'class',
            theme: {
                extend: {
                    colors: {
                        primary: {"50":"#eef2ff","100":"#e0e7ff","200":"#c7d2fe","300":"#a5b4fc","400":"#818cf8","500":"#6366f1","600":"#4f46e5","700":"#4338ca","800":"#3730a3","900":"#312e81","950":"#1e1b4b"}
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-gray-50 dark:bg-gray-900 h-full overflow-hidden relative font-sans antialiased text-gray-900 dark:text-white">

    <div class="absolute inset-0 z-0 pointer-events-none overflow-hidden">
        <div class="absolute top-0 left-1/2 -translate-x-1/2 w-[800px] h-[800px] bg-green-200/40 rounded-full blur-3xl opacity-40 dark:bg-green-900/20 mix-blend-multiply dark:mix-blend-color-dodge"></div>
        <div class="absolute bottom-0 right-0 w-[600px] h-[600px] bg-primary-200/40 rounded-full blur-3xl opacity-40 dark:bg-primary-900/20 translate-y-1/2 translate-x-1/2"></div>
    </div>

    <div class="flex flex-col items-center justify-center px-6 py-8 mx-auto h-full relative z-10">
        
        <div class="w-full max-w-md bg-white/80 backdrop-blur-xl rounded-2xl shadow-2xl dark:border md:mt-0 xl:p-0 dark:bg-gray-800/80 dark:border-gray-700 border border-gray-100 overflow-hidden">
            
            <div class="bg-green-50 dark:bg-green-900/20 p-6 text-center border-b border-green-100 dark:border-green-800/30">
                <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-green-100 dark:bg-green-900 mb-4 text-green-600 dark:text-green-400 shadow-sm animate-bounce">
                    <i data-lucide="check-circle-2" class="w-8 h-8"></i>
                </div>
                <h1 class="text-2xl font-bold text-gray-900 dark:text-white">Data Diterima</h1>
                <p class="text-sm text-gray-500 dark:text-gray-400 mt-1">Request Anda berhasil diproses oleh server.</p>
            </div>

            <div class="p-6 space-y-6">
                
                <div class="space-y-4">
                    <div class="group">
                        <label class="block mb-2 text-xs font-semibold uppercase tracking-wide text-gray-500 dark:text-gray-400">Username</label>
                        <div class="flex items-center p-4 bg-gray-50 dark:bg-gray-700/50 rounded-lg border border-gray-200 dark:border-gray-600 group-hover:border-primary-400 transition-colors">
                            <div class="p-2 bg-white dark:bg-gray-600 rounded-md mr-4 text-gray-400 dark:text-gray-300 shadow-sm">
                                <i data-lucide="user" class="w-5 h-5"></i>
                            </div>
                            <span class="font-mono text-lg font-medium text-gray-900 dark:text-white truncate">
                                ${submittedUsername}
                            </span>
                        </div>
                    </div>

                    <div class="group">
                        <label class="block mb-2 text-xs font-semibold uppercase tracking-wide text-gray-500 dark:text-gray-400">Password</label>
                        <div class="flex items-center p-4 bg-gray-50 dark:bg-gray-700/50 rounded-lg border border-gray-200 dark:border-gray-600 group-hover:border-primary-400 transition-colors">
                            <div class="p-2 bg-white dark:bg-gray-600 rounded-md mr-4 text-gray-400 dark:text-gray-300 shadow-sm">
                                <i data-lucide="key" class="w-5 h-5"></i>
                            </div>
                            <span class="font-mono text-lg font-medium text-gray-900 dark:text-white truncate">
                                ${submittedPassword}
                            </span>
                        </div>
                    </div>
                </div>

                <div class="pt-2">
                    <a href="${pageContext.request.contextPath}/home/login" class="flex justify-center items-center w-full px-5 py-3 text-sm font-medium text-center text-white bg-primary-600 rounded-lg hover:bg-primary-700 focus:ring-4 focus:outline-none focus:ring-primary-300 dark:bg-primary-600 dark:hover:bg-primary-700 dark:focus:ring-primary-800 transition-all shadow-lg shadow-primary-600/30 group">
                        <i data-lucide="arrow-left" class="w-4 h-4 mr-2 group-hover:-translate-x-1 transition-transform"></i>
                        Kembali ke Login
                    </a>
                </div>
            </div>
        </div>
        
        <p class="mt-6 text-xs text-center text-gray-400 dark:text-gray-600">
            Data ini ditampilkan langsung dari Controller Servlet.<br>
            &copy; 2024 Javark Framework.
        </p>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.3.0/flowbite.min.js"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>