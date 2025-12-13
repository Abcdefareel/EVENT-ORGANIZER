<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Javark - Modern Java MVC</title>
    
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
<body class="bg-gray-50 text-gray-900 dark:bg-gray-900 dark:text-white transition-colors duration-300">

    <nav class="fixed w-full z-50 top-0 start-0 border-b border-gray-200 dark:border-gray-700 bg-white/80 dark:bg-gray-900/80 backdrop-blur-md">
        <div class="max-w-screen-xl flex flex-wrap items-center justify-between mx-auto p-4">
            <a href="/" class="flex items-center space-x-2 rtl:space-x-reverse group">
                <div class="p-1.5 bg-primary-600 rounded-lg text-white group-hover:bg-primary-700 transition">
                    <i data-lucide="layers" class="w-6 h-6"></i>
                </div>
                <span class="self-center text-2xl font-bold whitespace-nowrap tracking-tight">Javark</span>
            </a>
            
            <div class="flex md:order-2 space-x-3 md:space-x-0 rtl:space-x-reverse">
                <a href="${pageContext.request.contextPath}/home/login" class="text-white bg-primary-600 hover:bg-primary-700 focus:ring-4 focus:outline-none focus:ring-primary-300 font-medium rounded-full text-sm px-6 py-2.5 text-center dark:bg-primary-600 dark:hover:bg-primary-700 dark:focus:ring-primary-800 transition-all shadow-lg shadow-primary-500/30">
                    Masuk
                </a>
                <button data-collapse-toggle="navbar-sticky" type="button" class="inline-flex items-center p-2 w-10 h-10 justify-center text-sm text-gray-500 rounded-lg md:hidden hover:bg-gray-100 focus:outline-none focus:ring-2 focus:ring-gray-200 dark:text-gray-400 dark:hover:bg-gray-700 dark:focus:ring-gray-600" aria-controls="navbar-sticky" aria-expanded="false">
                    <span class="sr-only">Buka menu</span>
                    <i data-lucide="menu" class="w-6 h-6"></i>
                </button>
            </div>
            
            <div class="items-center justify-between hidden w-full md:flex md:w-auto md:order-1" id="navbar-sticky">
                <ul class="flex flex-col p-4 md:p-0 mt-4 font-medium border border-gray-100 rounded-lg bg-gray-50 md:space-x-8 rtl:space-x-reverse md:flex-row md:mt-0 md:border-0 md:bg-transparent dark:bg-gray-800 md:dark:bg-transparent dark:border-gray-700">
                    <li>
                        <a href="#" class="block py-2 px-3 text-primary-600 rounded md:bg-transparent md:text-primary-600 md:p-0 md:dark:text-primary-500" aria-current="page">Beranda</a>
                    </li>
                    <li>
                        <a href="#fitur" class="block py-2 px-3 text-gray-900 rounded hover:bg-gray-100 md:hover:bg-transparent md:hover:text-primary-600 md:p-0 md:dark:hover:text-primary-500 dark:text-white dark:hover:bg-gray-700 dark:hover:text-white md:dark:hover:bg-transparent border-b border-transparent hover:border-primary-600 transition-all">Fitur</a>
                    </li>
                    <li>
                        <a href="#" class="block py-2 px-3 text-gray-900 rounded hover:bg-gray-100 md:hover:bg-transparent md:hover:text-primary-600 md:p-0 md:dark:hover:text-primary-500 dark:text-white dark:hover:bg-gray-700 dark:hover:text-white md:dark:hover:bg-transparent border-b border-transparent hover:border-primary-600 transition-all">Dokumentasi</a>
                    </li>
                    <li>
                        <a href="#" class="block py-2 px-3 text-gray-900 rounded hover:bg-gray-100 md:hover:bg-transparent md:hover:text-primary-600 md:p-0 md:dark:hover:text-primary-500 dark:text-white dark:hover:bg-gray-700 dark:hover:text-white md:dark:hover:bg-transparent border-b border-transparent hover:border-primary-600 transition-all">Kontak</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="relative bg-white dark:bg-gray-900 pt-24 pb-12 lg:pt-32 lg:pb-24 overflow-hidden">
        <div class="absolute inset-0 z-0">
            <div class="absolute top-0 left-1/2 -translate-x-1/2 w-[1000px] h-[500px] bg-primary-200/50 rounded-full blur-3xl opacity-30 dark:bg-primary-900/30 mix-blend-multiply dark:mix-blend-color-dodge"></div>
        </div>

        <div class="relative z-10 py-8 px-4 mx-auto max-w-screen-xl text-center lg:py-16">
            <a href="#" class="inline-flex justify-between items-center py-1 px-1 pr-4 mb-7 text-sm text-gray-700 bg-gray-100 rounded-full dark:bg-gray-800 dark:text-white hover:bg-gray-200 dark:hover:bg-gray-700 transition">
                <span class="text-xs bg-primary-600 rounded-full text-white px-3 py-1.5 mr-3">Baru</span> <span class="text-sm font-medium">Javark v1.0 Resmi Dirilis</span> 
                <i data-lucide="chevron-right" class="w-4 h-4 ml-2"></i>
            </a>
            
            <h1 class="mb-4 text-4xl font-extrabold tracking-tight leading-none text-gray-900 md:text-5xl lg:text-6xl dark:text-white">
                ${welcome}
            </h1>
            
            <p class="mb-8 text-lg font-normal text-gray-500 lg:text-xl sm:px-16 lg:px-48 dark:text-gray-400">
                Framework Java MVC yang <b>ringan</b>, <b>cepat</b>, dan <b>tanpa dependensi</b> berat. Dibangun khusus untuk tujuan edukasi dan pemahaman fundamental Servlet API.
            </p>
            
            <div class="flex flex-col space-y-4 sm:flex-row sm:justify-center sm:space-y-0 sm:space-x-4">
                <a href="#fitur" class="inline-flex justify-center items-center py-3 px-5 text-base font-medium text-center text-white rounded-lg bg-primary-600 hover:bg-primary-700 focus:ring-4 focus:ring-primary-300 dark:focus:ring-primary-900 transition-all shadow-lg shadow-primary-600/30">
                    Mulai Belajar
                    <i data-lucide="arrow-right" class="w-4 h-4 ml-2"></i>
                </a>
                <a href="https://github.com/amiral-creator/javark" target="_blank" class="inline-flex justify-center items-center py-3 px-5 text-base font-medium text-center text-gray-900 rounded-lg border border-gray-300 hover:bg-gray-100 focus:ring-4 focus:ring-gray-100 dark:text-white dark:border-gray-700 dark:hover:bg-gray-800 dark:focus:ring-gray-800 transition">
                    <i data-lucide="github" class="w-4 h-4 mr-2"></i>
                    Lihat di GitHub
                </a>  
            </div>
        </div>
    </section>

    <section id="fitur" class="bg-gray-50 dark:bg-gray-800/50 py-16">
        <div class="py-8 px-4 mx-auto max-w-screen-xl lg:px-6">
            <div class="max-w-screen-md mb-8 lg:mb-16 text-center mx-auto">
                <h2 class="mb-4 text-4xl tracking-tight font-extrabold text-gray-900 dark:text-white">Kenapa Memilih <span class="text-primary-600">Javark?</span></h2>
                <p class="text-gray-500 sm:text-xl dark:text-gray-400">Kami fokus pada kesederhanaan dan performa tanpa mengorbankan struktur kode yang rapi.</p>
            </div>
            
            <div class="grid gap-8 md:grid-cols-2 lg:grid-cols-3">
                
                <div class="p-6 bg-white rounded-xl border border-gray-200 shadow-sm dark:bg-gray-800 dark:border-gray-700 hover:shadow-xl hover:-translate-y-1 transition-all duration-300 group">
                    <div class="flex justify-center items-center mb-4 w-12 h-12 rounded-lg bg-primary-100 dark:bg-primary-900/50 text-primary-600 dark:text-primary-300 group-hover:scale-110 transition-transform">
                        <i data-lucide="route" class="w-6 h-6"></i>
                    </div>
                    <h3 class="mb-2 text-xl font-bold text-gray-900 dark:text-white">Routing Dinamis</h3>
                    <p class="text-gray-500 dark:text-gray-400">Sistem routing pintar berbasis Regex. Mampu menangani parameter URL kompleks seperti <code class="text-primary-600 text-sm bg-primary-50 px-1 rounded">/users/{id}</code> dengan mudah.</p>
                </div>

                <div class="p-6 bg-white rounded-xl border border-gray-200 shadow-sm dark:bg-gray-800 dark:border-gray-700 hover:shadow-xl hover:-translate-y-1 transition-all duration-300 group">
                    <div class="flex justify-center items-center mb-4 w-12 h-12 rounded-lg bg-primary-100 dark:bg-primary-900/50 text-primary-600 dark:text-primary-300 group-hover:scale-110 transition-transform">
                        <i data-lucide="layout-template" class="w-6 h-6"></i>
                    </div>
                    <h3 class="mb-2 text-xl font-bold text-gray-900 dark:text-white">Arsitektur MVC</h3>
                    <p class="text-gray-500 dark:text-gray-400">Pemisahan tegas antara <b>Model</b>, <b>View</b>, dan <b>Controller</b> membuat kode Anda lebih terorganisir dan mudah dipelihara.</p>
                </div>

                <div class="p-6 bg-white rounded-xl border border-gray-200 shadow-sm dark:bg-gray-800 dark:border-gray-700 hover:shadow-xl hover:-translate-y-1 transition-all duration-300 group">
                    <div class="flex justify-center items-center mb-4 w-12 h-12 rounded-lg bg-primary-100 dark:bg-primary-900/50 text-primary-600 dark:text-primary-300 group-hover:scale-110 transition-transform">
                        <i data-lucide="terminal" class="w-6 h-6"></i>
                    </div>
                    <h3 class="mb-2 text-xl font-bold text-gray-900 dark:text-white">Mode CLI</h3>
                    <p class="text-gray-500 dark:text-gray-400">Jalankan controller via terminal! Sangat berguna untuk seeding database, maintenance, atau cron job.</p>
                </div>

                <div class="p-6 bg-white rounded-xl border border-gray-200 shadow-sm dark:bg-gray-800 dark:border-gray-700 hover:shadow-xl hover:-translate-y-1 transition-all duration-300 group">
                    <div class="flex justify-center items-center mb-4 w-12 h-12 rounded-lg bg-primary-100 dark:bg-primary-900/50 text-primary-600 dark:text-primary-300 group-hover:scale-110 transition-transform">
                        <i data-lucide="box" class="w-6 h-6"></i>
                    </div>
                    <h3 class="mb-2 text-xl font-bold text-gray-900 dark:text-white">Zero Dependency</h3>
                    <p class="text-gray-500 dark:text-gray-400">Murni Java Servlet API. Tidak ada library "magic" yang memberatkan aplikasi Anda. Ringan dan cepat.</p>
                </div>

                <div class="p-6 bg-white rounded-xl border border-gray-200 shadow-sm dark:bg-gray-800 dark:border-gray-700 hover:shadow-xl hover:-translate-y-1 transition-all duration-300 group">
                    <div class="flex justify-center items-center mb-4 w-12 h-12 rounded-lg bg-primary-100 dark:bg-primary-900/50 text-primary-600 dark:text-primary-300 group-hover:scale-110 transition-transform">
                        <i data-lucide="settings" class="w-6 h-6"></i>
                    </div>
                    <h3 class="mb-2 text-xl font-bold text-gray-900 dark:text-white">Konfigurasi Terpusat</h3>
                    <p class="text-gray-500 dark:text-gray-400">Lupakan XML yang rumit. Semua rute diatur dalam satu file Java (<code class="text-sm">Routes.java</code>) yang mudah dibaca.</p>
                </div>

                <div class="p-6 bg-white rounded-xl border border-gray-200 shadow-sm dark:bg-gray-800 dark:border-gray-700 hover:shadow-xl hover:-translate-y-1 transition-all duration-300 group">
                    <div class="flex justify-center items-center mb-4 w-12 h-12 rounded-lg bg-primary-100 dark:bg-primary-900/50 text-primary-600 dark:text-primary-300 group-hover:scale-110 transition-transform">
                        <i data-lucide="shield-check" class="w-6 h-6"></i>
                    </div>
                    <h3 class="mb-2 text-xl font-bold text-gray-900 dark:text-white">Aman & Terkontrol</h3>
                    <p class="text-gray-500 dark:text-gray-400">Kendali penuh atas request dan response. Memudahkan implementasi filter keamanan dan middleware.</p>
                </div>

            </div>
        </div>
    </section>

    <footer class="bg-white border-t border-gray-200 dark:bg-gray-900 dark:border-gray-800">
        <div class="w-full mx-auto max-w-screen-xl p-4 md:py-8">
            <div class="sm:flex sm:items-center sm:justify-between">
                <a href="/" class="flex items-center mb-4 sm:mb-0 space-x-2 rtl:space-x-reverse">
                    <i data-lucide="layers" class="w-6 h-6 text-primary-600"></i>
                    <span class="self-center text-2xl font-semibold whitespace-nowrap dark:text-white">Javark</span>
                </a>
                <ul class="flex flex-wrap items-center mb-6 text-sm font-medium text-gray-500 sm:mb-0 dark:text-gray-400">
                    <li>
                        <a href="#" class="hover:underline me-4 md:me-6 hover:text-primary-600">Tentang Kami</a>
                    </li>
                    <li>
                        <a href="#" class="hover:underline me-4 md:me-6 hover:text-primary-600">Privacy Policy</a>
                    </li>
                    <li>
                        <a href="#" class="hover:underline me-4 md:me-6 hover:text-primary-600">Lisensi</a>
                    </li>
                    <li>
                        <a href="#" class="hover:underline hover:text-primary-600">Kontak</a>
                    </li>
                </ul>
            </div>
            <hr class="my-6 border-gray-200 sm:mx-auto dark:border-gray-700 lg:my-8" />
            <span class="block text-sm text-gray-500 sm:text-center dark:text-gray-400">© 2024 <a href="/" class="hover:underline text-primary-600">Javark™</a>. All Rights Reserved.</span>
        </div>
    </footer>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.3.0/flowbite.min.js"></script>
    <script>
        // Initialize Lucide Icons
        lucide.createIcons();
    </script>
</body>
</html>