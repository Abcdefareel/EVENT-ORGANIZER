<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<header class="fixed top-0 left-0 right-0 z-50 transition-all duration-300 bg-white/80 backdrop-blur-md border-b border-gray-100" 
        x-data="{ scrolled: false }" 
        @scroll.window="scrolled = (window.scrollY > 20)">
    <nav class="container mx-auto px-6 py-4">
        <div class="flex items-center justify-between">
            <!-- Logo / Brand -->
            <a href="/" class="text-2xl font-bold text-purple-700">
                EO Premium
            </a>

            <!-- Desktop Menu -->
            <div class="hidden md:flex items-center space-x-8">
                <a href="#" class="text-gray-700 hover:text-purple-700 transition font-medium">Beranda</a>
                <a href="#" class="text-gray-700 hover:text-purple-700 transition font-medium">Order Event</a>
                <a href="#" class="text-gray-700 hover:text-purple-700 transition font-medium">Daftar EO</a>
                <a href="#" class="text-gray-700 hover:text-purple-700 transition font-medium">Payment</a>
                <a href="#" class="text-gray-700 hover:text-purple-700 transition font-medium">Tentang Kami</a>
            </div>

            <!-- Tombol Masuk -->
            <div class="flex items-center">
                <a href="#login" 
                   class="bg-gradient-to-r from-purple-600 to-pink-600 text-white px-6 py-2.5 rounded-full font-medium hover:shadow-lg transition shadow-md">
                    MASUK
                </a>

                <!-- Mobile Menu Button (Flowbite) -->
                <button data-collapse-toggle="mobile-menu" type="button" 
                        class="md:hidden inline-flex items-center p-2 rounded-lg text-gray-700 hover:bg-gray-100 focus:outline-none" 
                        aria-controls="mobile-menu" aria-expanded="false">
                    <i data-lucide="menu" class="w-6 h-6"></i>
                </button>
            </div>
        </div>

        <!-- Mobile Menu (Flowbite) -->
        <div class="md:hidden hidden" id="mobile-menu">
            <div class="pt-4 pb-3 space-y-1 bg-white border-t border-gray-200 mt-4">
                <a href="#" class="block px-4 py-2 text-gray-700 hover:bg-purple-50 hover:text-purple-700">Beranda</a>
                <a href="#" class="block px-4 py-2 text-gray-700 hover:bg-purple-50 hover:text-purple-700">Order Event</a>
                <a href="#" class="block px-4 py-2 text-gray-700 hover:bg-purple-50 hover:text-purple-700">Daftar EO</a>
                <a href="#" class="block px-4 py-2 text-gray-700 hover:bg-purple-50 hover:text-purple-700">Payment</a>
                <a href="#" class="block px-4 py-2 text-gray-700 hover:bg-purple-50 hover:text-purple-700">Tentang Kami</a>
            </div>
        </div>
    </nav>
</header>

<!-- Script untuk Lucide Icons & Alpine.js (diperlukan untuk @scroll jika pakai x-data) -->
<script src="https://unpkg.com/alpinejs" defer></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        lucide.createIcons();
    });
</script>