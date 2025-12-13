<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id" class="h-full">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Masuk - Javark</title>
    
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
        <div class="absolute top-0 left-1/2 -translate-x-1/2 w-[800px] h-[800px] bg-primary-200/40 rounded-full blur-3xl opacity-40 dark:bg-primary-900/20 mix-blend-multiply dark:mix-blend-color-dodge"></div>
        <div class="absolute bottom-0 right-0 w-[600px] h-[600px] bg-purple-200/40 rounded-full blur-3xl opacity-40 dark:bg-purple-900/20 translate-y-1/2 translate-x-1/2"></div>
    </div>

    <div class="flex flex-col items-center justify-center px-6 py-8 mx-auto h-full relative z-10">
        
        <a href="${pageContext.request.contextPath}/" class="flex items-center mb-8 text-3xl font-bold text-gray-900 dark:text-white group transition-transform hover:scale-105">
            <div class="p-2 bg-primary-600 rounded-xl text-white mr-3 shadow-lg shadow-primary-600/30 group-hover:bg-primary-700 transition">
                <i data-lucide="layers" class="w-8 h-8"></i>
            </div>
            Javark
        </a>

        <div class="w-full bg-white/80 backdrop-blur-xl rounded-2xl shadow-2xl dark:border md:mt-0 sm:max-w-md xl:p-0 dark:bg-gray-800/80 dark:border-gray-700 border border-gray-100">
            <div class="p-6 space-y-4 md:space-y-6 sm:p-8">
                
                <div class="text-center">
                    <h1 class="text-xl font-bold leading-tight tracking-tight text-gray-900 md:text-2xl dark:text-white">
                        Selamat Datang Kembali
                    </h1>
                    <p class="text-sm font-light text-gray-500 dark:text-gray-400 mt-2">
                        Masuk untuk mengelola aplikasi Anda.
                    </p>
                </div>

                <form class="space-y-4 md:space-y-6" action="${pageContext.request.contextPath}/login/process" method="POST">
                    
                    <div>
                        <label for="username" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Nama Pengguna</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 start-0 flex items-center ps-3.5 pointer-events-none">
                                <i data-lucide="user" class="w-5 h-5 text-gray-400 dark:text-gray-500"></i>
                            </div>
                            <input type="text" name="username" id="username" class="bg-gray-50 border border-gray-300 text-gray-900 sm:text-sm rounded-lg focus:ring-primary-500 focus:border-primary-500 block w-full ps-11 p-3 dark:bg-gray-700/50 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500 transition-all shadow-sm" placeholder="nama_pengguna" required="">
                        </div>
                    </div>

                    <div>
                        <label for="password" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Kata Sandi</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 start-0 flex items-center ps-3.5 pointer-events-none">
                                <i data-lucide="lock" class="w-5 h-5 text-gray-400 dark:text-gray-500"></i>
                            </div>
                            <input type="password" name="password" id="password" placeholder="••••••••" class="bg-gray-50 border border-gray-300 text-gray-900 sm:text-sm rounded-lg focus:ring-primary-500 focus:border-primary-500 block w-full ps-11 p-3 dark:bg-gray-700/50 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-primary-500 dark:focus:border-primary-500 transition-all shadow-sm" required="">
                        </div>
                    </div>

                    <div class="flex items-center justify-between">
                        <div class="flex items-start">
                            <div class="flex items-center h-5">
                                <input id="remember" aria-describedby="remember" type="checkbox" class="w-4 h-4 border border-gray-300 rounded bg-gray-50 focus:ring-3 focus:ring-primary-300 dark:bg-gray-700 dark:border-gray-600 dark:focus:ring-primary-600 dark:ring-offset-gray-800 cursor-pointer">
                            </div>
                            <div class="ml-3 text-sm">
                                <label for="remember" class="text-gray-500 dark:text-gray-300 cursor-pointer select-none">Ingat saya</label>
                            </div>
                        </div>
                        <a href="#" class="text-sm font-medium text-primary-600 hover:underline dark:text-primary-400 hover:text-primary-800 transition">Lupa kata sandi?</a>
                    </div>

                    <button type="submit" class="w-full text-white bg-primary-600 hover:bg-primary-700 focus:ring-4 focus:outline-none focus:ring-primary-300 font-medium rounded-lg text-sm px-5 py-3 text-center dark:bg-primary-600 dark:hover:bg-primary-700 dark:focus:ring-primary-800 flex justify-center items-center gap-2 transition-all shadow-lg shadow-primary-600/30 hover:-translate-y-0.5">
                        Masuk Sekarang
                        <i data-lucide="arrow-right" class="w-4 h-4"></i>
                    </button>
                    
                    <p class="text-sm font-light text-center text-gray-500 dark:text-gray-400">
                        Belum punya akun? <a href="#" class="font-medium text-primary-600 hover:underline dark:text-primary-400">Daftar disini</a>
                    </p>
                </form>
            </div>
        </div>
        
        <p class="mt-8 text-xs text-gray-400 dark:text-gray-600">
            &copy; 2024 Javark Framework. All rights reserved.
        </p>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.3.0/flowbite.min.js"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>