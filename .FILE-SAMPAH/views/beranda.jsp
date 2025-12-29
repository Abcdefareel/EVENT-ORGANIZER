<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EO Premium - Event Organizer Profesional</title>
    
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    
    <!-- Flowbite -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.3.0/flowbite.min.css" rel="stylesheet" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.3.0/flowbite.min.js"></script>
    
    <!-- Lucide Icons -->
    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.js"></script>
    
    <!-- Alpine.js untuk efek scroll header -->
    <script src="https://unpkg.com/alpinejs" defer></script>
    
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            lucide.createIcons();
        });
    </script>
</head>
<body class="bg-white text-gray-900">

    <!-- Header dari partials -->
    <%@ include file="partials/header.jsp" %>

    <!-- Hero Section - Sesuai gambar Anda -->
    <section class="relative bg-gradient-to-r from-purple-600 via-purple-700 to-pink-600 py-32 md:py-48">
        <div class="container mx-auto px-6 text-center">
            <h1 class="text-4xl md:text-5xl lg:text-6xl font-bold text-white mb-6 leading-tight">
                Wujudkan Acara Impian Anda<br>
                dengan Sentuhan Profesional
            </h1>
            <p class="text-lg md:text-xl text-white/90 mb-12 max-w-3xl mx-auto">
                Event Organizer terpercaya untuk wedding, corporate, konser, dan segala acara spesial Anda.
            </p>
            <div class="flex flex-col sm:flex-row gap-4 justify-center items-center">
                <a href="#contact" class="bg-white text-purple-700 px-8 py-3.5 rounded-full font-medium hover:bg-gray-100 transition shadow-lg text-lg">
                    Konsultasi Gratis
                </a>
                <a href="#portfolio" class="border-2 border-white text-white px-8 py-3.5 rounded-full font-medium hover:bg-white hover:text-purple-700 transition text-lg">
                    Lihat Portofolio
                </a>
            </div>
        </div>
    </section>

    <!-- Layanan Kami Section - Modern Minimalis -->
    <section class="py-20 md:py-32 bg-gray-50">
        <div class="container mx-auto px-6">
            <div class="text-center mb-16">
                <h2 class="text-3xl md:text-4xl font-bold mb-4">Layanan Kami</h2>
                <p class="text-lg text-gray-600">Solusi lengkap untuk setiap jenis acara</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-3 gap-10 max-w-6xl mx-auto">
                <!-- Wedding -->
                <div class="bg-white rounded-3xl p-10 text-center shadow-lg hover:shadow-2xl transition duration-300">
                    <div class="w-20 h-20 mx-auto mb-8 bg-purple-100 rounded-full flex items-center justify-center">
                        <i data-lucide="heart-handshake" class="w-10 h-10 text-purple-600"></i>
                    </div>
                    <h3 class="text-2xl font-semibold mb-4">Wedding Organizer</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Pernikahan impian dari konsep hingga hari H, dengan detail sempurna dan personal.
                    </p>
                </div>

                <!-- Corporate -->
                <div class="bg-white rounded-3xl p-10 text-center shadow-lg hover:shadow-2xl transition duration-300">
                    <div class="w-20 h-20 mx-auto mb-8 bg-purple-100 rounded-full flex items-center justify-center">
                        <i data-lucide="calendar-check" class="w-10 h-10 text-purple-600"></i>
                    </div>
                    <h3 class="text-2xl font-semibold mb-4">Corporate Event</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Seminar, gathering, product launch, dan acara perusahaan yang profesional.
                    </p>
                </div>

                <!-- Entertainment -->
                <div class="bg-white rounded-3xl p-10 text-center shadow-lg hover:shadow-2xl transition duration-300">
                    <div class="w-20 h-20 mx-auto mb-8 bg-purple-100 rounded-full flex items-center justify-center">
                        <i data-lucide="mic" class="w-10 h-10 text-purple-600"></i>
                    </div>
                    <h3 class="text-2xl font-semibold mb-4">Konser & Entertainment</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Produksi konser, festival musik, dan event hiburan berskala besar.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section (opsional, bisa ditambahkan portofolio/testimoni di sini nanti) -->
    <section id="contact" class="py-20 bg-gradient-to-r from-purple-600 to-pink-600 text-white">
        <div class="container mx-auto px-6 text-center">
            <h2 class="text-4xl font-bold mb-6">Siap Wujudkan Acara Impian Anda?</h2>
            <p class="text-xl mb-10 max-w-2xl mx-auto">Hubungi kami sekarang untuk konsultasi gratis!</p>
            <a href="mailto:info@eopremium.id" class="bg-white text-purple-700 px-10 py-4 rounded-full font-semibold hover:bg-gray-100 transition inline-flex items-center shadow-lg">
                <i data-lucide="mail" class="w-6 h-6 mr-3"></i>
                Hubungi Sekarang
            </a>
        </div>
    </section>

    <!-- Footer dari partials -->
    <%@ include file="partials/footer.jsp" %>

</body>
</html>