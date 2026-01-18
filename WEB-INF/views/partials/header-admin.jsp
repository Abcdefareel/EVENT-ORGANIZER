<!DOCTYPE html>
<html lang="id">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Eventify - Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link
      href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.css"
      rel="stylesheet"
    />
    <link
      href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap"
      rel="stylesheet"
    />
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
      body {
        font-family: "Plus Jakarta Sans", sans-serif;
      }
      .nav-active {
        background-color: #5850ec; /* Indigo-600 */
        color: white !important;
        box-shadow: 0 10px 15px -3px rgba(88, 80, 236, 0.3);
      }
    </style>
  </head>
  <body class="bg-[#F8FAFC]">
    <aside
      class="fixed top-0 left-0 z-40 w-72 h-screen bg-white border-r border-slate-100 hidden md:block"
    >
      <div class="h-full px-8 py-10 flex flex-col">
        <div class="flex items-center gap-4 mb-14 px-2">
          <div
            class="w-12 h-12 bg-[#5850ec] rounded-2xl flex items-center justify-center shadow-lg text-white"
          >
            <i data-lucide="layout-grid" class="w-7 h-7"></i>
          </div>
          <span
            class="text-2xl font-extrabold tracking-tighter text-slate-900 uppercase"
            >EVENTIFY.</span
          >
        </div>

        <nav class="space-y-4 flex-1">
          <a
            href="${pageContext.request.contextPath}/dashboard/admin"
            class="flex items-center p-4 text-slate-500 hover:bg-slate-50 rounded-2xl transition font-bold"
            id="side-ringkasan"
          >
            <i data-lucide="grid" class="w-6 h-6 mr-4"></i> Ringkasan
          </a>

          <a
            href="${pageContext.request.contextPath}/jadwal/admin"
            class="flex items-center p-4 text-slate-500 hover:bg-slate-50 rounded-2xl transition font-bold"
            id="side-jadwal"
          >
            <i data-lucide="calendar" class="w-6 h-6 mr-4"></i> Daftar Event
          </a>

          <a
            href="${pageContext.request.contextPath}/pendapatan/admin"
            class="flex items-center p-4 text-slate-500 hover:bg-slate-50 rounded-2xl transition font-bold"
            id="side-pendapatan"
          >
            <i data-lucide="wallet" class="w-6 h-6 mr-4"></i> Pendapatan
          </a>

          <a
            href="${pageContext.request.contextPath}/biodata/admin"
            class="flex items-center p-4 text-slate-500 hover:bg-slate-50 rounded-2xl transition font-bold"
            id="side-klien"
          >
            <i data-lucide="user-circle" class="w-6 h-6 mr-4"></i> Biodata Klien
          </a>
        </nav>

        <div class="mt-auto">
          <a
            href="${pageContext.request.contextPath}/login"
            class="flex items-center p-4 text-slate-500 hover:bg-red-50 hover:text-red-600 rounded-2xl transition font-bold"
          >
            <i data-lucide="log-out" class="w-6 h-6 mr-4"></i> Keluar
          </a>
        </div>
      </div>
    </aside>

    <!-- Script untuk mendeteksi URL dan mengaktifkan menu sidebar yang sesuai -->
    <script>
      document.addEventListener("DOMContentLoaded", function () {
        const path = window.location.pathname;

        function setActive(id) {
          const el = document.getElementById(id);
          if (el) {
            el.classList.add("nav-active");
          }
        }

        if (path.includes("/dashboard/admin")) {
          setActive("side-ringkasan");
        } else if (path.includes("/jadwal/admin")) {
          setActive("side-jadwal");
        } else if (path.includes("/pendapatan/admin")) {
          setActive("side-pendapatan");
        } else if (path.includes("/biodata/admin")) {
          setActive("side-klien");
        }
      });
    </script>
  </body>
</html>
