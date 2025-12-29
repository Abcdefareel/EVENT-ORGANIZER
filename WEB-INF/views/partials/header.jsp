<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Eventify - Modern Event Organizer</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet" />
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        body { font-family: "Inter", sans-serif; }
        
        /* Animasi Underline untuk Menu Aktif/Hover */
        .nav-link {
            position: relative;
            transition: color 0.3s ease;
        }
        .nav-link::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -2px;
            left: 0;
            background-color: #4f46e5;
            transition: width 0.3s ease;
        }
        .nav-link:hover::after, .nav-link.active::after {
            width: 100%;
        }
        .nav-link.active {
            color: #4f46e5 !important;
            font-weight: 700;
        }
    </style>
</head>

<body class="bg-gray-50 text-gray-900">
    <nav class="bg-white/80 backdrop-blur-md border-b border-gray-100 fixed w-full z-50 top-0 start-0">
        <div class="max-w-screen-xl flex flex-wrap items-center justify-between mx-auto p-4">
            <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-3 group">
                <span class="self-center text-2xl font-bold tracking-tighter text-indigo-600 group-hover:scale-105 transition-transform">EVENTIFY.</span>
            </a>
            
            <div class="flex md:order-2 space-x-3">
                <a href="${pageContext.request.contextPath}/login/process"
                   class="text-white bg-indigo-600 hover:bg-indigo-700 hover:shadow-lg hover:shadow-indigo-200 active:scale-95 font-medium rounded-full text-sm px-6 py-2.5 transition-all">
                    Login
                </a>
                <button data-collapse-toggle="navbar-sticky" type="button"
                    class="inline-flex items-center p-2 w-10 h-10 justify-center text-sm text-gray-500 rounded-lg md:hidden hover:bg-gray-100">
                    <i data-lucide="menu"></i>
                </button>
            </div>

            <div class="items-center justify-between hidden w-full md:flex md:w-auto md:order-1" id="navbar-sticky">
                <ul class="flex flex-col p-4 md:p-0 mt-4 font-medium border border-gray-100 rounded-lg bg-gray-50 md:space-x-8 md:flex-row md:mt-0 md:border-0 md:bg-transparent">
                    <li>
                        <a href="${pageContext.request.contextPath}/" 
                           class="nav-link block py-2 px-3 text-gray-600 hover:text-indigo-600 active:scale-95 transition-transform" 
                           id="nav-home">Beranda</a>
                    </li>
                    <li>
                        <a href="${pageContext.request.contextPath}/event/order" 
                           class="nav-link block py-2 px-3 text-gray-600 hover:text-indigo-600 active:scale-95 transition-transform" 
                           id="nav-order">Order Event</a>
                    </li>
                    <li>
                        <a href="${pageContext.request.contextPath}/event/daftar" 
                           class="nav-link block py-2 px-3 text-gray-600 hover:text-indigo-600 active:scale-95 transition-transform" 
                           id="nav-daftar">Daftarkan Event</a>
                    </li>
                    <li>
                        <a href="${pageContext.request.contextPath}/event/riwayat-eo" 
                           class="nav-link block py-2 px-3 text-gray-600 hover:text-indigo-600 active:scale-95 transition-transform" 
                           id="nav-daftar">Daftar Mitra/Member</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <script>
        // Inisialisasi Lucide Icons
        lucide.createIcons();

        // Logic sederhana untuk menandai menu aktif berdasarkan URL
        const currentPath = window.location.pathname;
        const navLinks = document.querySelectorAll('.nav-link');
        
        navLinks.forEach(link => {
            if (link.getAttribute('href') === currentPath || 
               (currentPath === '/' && link.id === 'nav-home')) {
                link.classList.add('active');
            }
            
            // Efek klik (feedback visual saat ditekan)
            link.addEventListener('click', () => {
                navLinks.forEach(l => l.classList.remove('active'));
                link.classList.add('active');
            });
        });
    </script>
</body>
</html>