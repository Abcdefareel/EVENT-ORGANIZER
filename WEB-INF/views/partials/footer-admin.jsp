<!-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Eventify - Dashboard</title>
    
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet" />
    <script src="https://unpkg.com/lucide@latest"></script>
    
    <style>
        body { 
            font-family: "Plus Jakarta Sans", sans-serif; 
            overflow-x: hidden;
        }

        /* Transisi Default Link */
        .nav-link {
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
        }

        /* Efek Saat Menu Aktif (Warna Biru & Geser) */
        .nav-active {
            background-color: #5850ec !important;
            color: white !important;
            box-shadow: 0 10px 25px -5px rgba(88, 80, 236, 0.4);
            transform: translateX(12px);
        }

        /* Animasi Konten Halaman (Fade In Up) */
        .content-animate {
            animation: fadeInPage 0.7s ease-out forwards;
        }

        @keyframes fadeInPage {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Hover Effect untuk menu tidak aktif */
        .nav-link:not(.nav-active):hover {
            transform: translateX(8px);
            background-color: #f1f5f9;
            color: #5850ec;
        }
    </style>
</head>
<body class="bg-[#F8FAFC]">

    <aside class="fixed top-0 left-0 z-40 w-72 h-screen bg-white border-r border-slate-100 hidden md:block">
        <div class="h-full px-8 py-10 flex flex-col">
            
            <div class="flex items-center gap-4 mb-14 px-2">
                <div class="w-12 h-12 bg-[#5850ec] rounded-2xl flex items-center justify-center shadow-lg text-white">
                    <i data-lucide="sparkles" class="w-7 h-7"></i>
                </div>
                <span class="text-2xl font-extrabold tracking-tighter text-slate-900 uppercase">EVENTIFY.</span>
            </div>

            <nav class="space-y-4 flex-1">
                <a href="${pageContext.request.contextPath}/dashboard/admin" 
                   class="nav-link flex items-center p-4 text-slate-500 rounded-2xl font-bold" 
                   id="side-dashboard">
                    <i data-lucide="layout-dashboard" class="w-6 h-6 mr-4"></i> Ringkasan
                </a>
                
                <a href="${pageContext.request.contextPath}/jadwal/admin" 
                   class="nav-link flex items-center p-4 text-slate-500 rounded-2xl font-bold" 
                   id="side-jadwal">
                    <i data-lucide="calendar-days" class="w-6 h-6 mr-4"></i> Jadwal Event
                </a>

                <a href="${pageContext.request.contextPath}/pendapatan/admin" 
                   class="nav-link flex items-center p-4 text-slate-500 rounded-2xl font-bold" 
                   id="side-pendapatan">
                    <i data-lucide="badge-dollar-sign" class="w-6 h-6 mr-4"></i> Pendapatan
                </a>

                <a href="${pageContext.request.contextPath}/biodata/admin" 
                   class="nav-link flex items-center p-4 text-slate-500 rounded-2xl font-bold" 
                   id="side-biodata">
                    <i data-lucide="contact-2" class="w-6 h-6 mr-4"></i> Data Klien
                </a>
            </nav>

            <div class="mt-auto border-t border-slate-50 pt-6 px-4">
                 <div class="flex items-center gap-3">
                     <div class="w-2 h-2 bg-emerald-500 rounded-full animate-pulse"></div>
                     <p class="text-slate-400 font-bold text-xs uppercase tracking-widest">Admin Access</p>
                 </div>
            </div>
        </div>
    </aside>

    <div class="md:ml-72 min-h-screen flex flex-col">
        <main class="p-10 flex-grow content-animate"> -->