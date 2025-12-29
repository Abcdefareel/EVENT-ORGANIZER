<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <title>Admin Dashboard | EO Premium</title>

  <!-- Tailwind CDN -->
  <script src="https://cdn.tailwindcss.com"></script>

  <!-- Flowbite -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.5.2/flowbite.min.css" rel="stylesheet" />

  <!-- Lucide Icons -->
  <script src="https://unpkg.com/lucide@latest"></script>

  <!-- Custom Theme -->
  <script>
    tailwind.config = {
      theme: {
        extend: {
          colors: {
            primary: "#5b2be0",
            secondary: "#d63384",
          },
        },
      },
    };
  </script>
</head>

<body class="bg-gray-100 font-sans">

<!-- WRAPPER -->
<div class="flex min-h-screen">

  <!-- SIDEBAR -->
  <aside class="w-64 bg-gradient-to-b from-primary to-secondary text-white hidden md:flex flex-col">
    <div class="p-6 text-2xl font-bold text-center border-b border-white/20">
      EO Premium
    </div>

    <nav class="flex-1 p-4 space-y-2">
      <a href="#" class="flex items-center gap-3 p-3 rounded-lg bg-white/20">
        <i data-lucide="layout-dashboard"></i> Dashboard
      </a>
      <a href="#" class="flex items-center gap-3 p-3 rounded-lg hover:bg-white/20">
        <i data-lucide="calendar-check"></i> Order Event
      </a>
      <a href="#" class="flex items-center gap-3 p-3 rounded-lg hover:bg-white/20">
        <i data-lucide="folder"></i> Data Event
      </a>
      <a href="#" class="flex items-center gap-3 p-3 rounded-lg hover:bg-white/20">
        <i data-lucide="users"></i> Client
      </a>
      <a href="#" class="flex items-center gap-3 p-3 rounded-lg hover:bg-white/20">
        <i data-lucide="credit-card"></i> Payment
      </a>
      <a href="#" class="flex items-center gap-3 p-3 rounded-lg hover:bg-white/20">
        <i data-lucide="image"></i> Portofolio
      </a>
    </nav>

    <div class="p-4 border-t border-white/20">
      <button class="flex items-center gap-2 w-full justify-center p-3 rounded-lg bg-white/10 hover:bg-white/20">
        <i data-lucide="log-out"></i> Logout
      </button>
    </div>
  </aside>

  <!-- MAIN CONTENT -->
  <main class="flex-1">

    <!-- TOPBAR -->
    <header class="bg-white shadow px-6 py-4 flex justify-between items-center">
      <h1 class="text-2xl font-semibold">Dashboard Admin</h1>
      <div class="flex items-center gap-3">
        <span class="text-sm text-gray-600">Admin EO</span>
        <img src="https://i.pravatar.cc/40" class="rounded-full" />
      </div>
    </header>

    <!-- CONTENT -->
    <section class="p-6 space-y-6">

      <!-- STATS -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-6">
        <div class="bg-white rounded-xl shadow p-5">
          <div class="flex items-center justify-between">
            <h3 class="text-gray-500">Total Event</h3>
            <i data-lucide="calendar"></i>
          </div>
          <p class="text-3xl font-bold mt-2">128</p>
        </div>

        <div class="bg-white rounded-xl shadow p-5">
          <div class="flex items-center justify-between">
            <h3 class="text-gray-500">Order Masuk</h3>
            <i data-lucide="clipboard-list"></i>
          </div>
          <p class="text-3xl font-bold mt-2">42</p>
        </div>

        <div class="bg-white rounded-xl shadow p-5">
          <div class="flex items-center justify-between">
            <h3 class="text-gray-500">Pending</h3>
            <i data-lucide="clock"></i>
          </div>
          <p class="text-3xl font-bold mt-2">8</p>
        </div>

        <div class="bg-gradient-to-r from-primary to-secondary text-white rounded-xl shadow p-5">
          <div class="flex items-center justify-between">
            <h3>Pendapatan</h3>
            <i data-lucide="wallet"></i>
          </div>
          <p class="text-3xl font-bold mt-2">Rp 245 jt</p>
        </div>
      </div>

      <!-- TABLE -->
      <div class="bg-white rounded-xl shadow p-6">
        <h2 class="text-xl font-semibold mb-4">Order Event Terbaru</h2>

        <div class="relative overflow-x-auto">
          <table class="w-full text-sm text-left text-gray-600">
            <thead class="text-gray-700 bg-gray-50">
              <tr>
                <th class="px-6 py-3">Nama Klien</th>
                <th class="px-6 py-3">Jenis Event</th>
                <th class="px-6 py-3">Tanggal</th>
                <th class="px-6 py-3">Status</th>
              </tr>
            </thead>
            <tbody>
              <tr class="border-b">
                <td class="px-6 py-4">Andi</td>
                <td class="px-6 py-4">Wedding</td>
                <td class="px-6 py-4">20-08-2025</td>
                <td class="px-6 py-4">
                  <span class="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs">
                    Confirmed
                  </span>
                </td>
              </tr>

              <tr>
                <td class="px-6 py-4">PT Maju Jaya</td>
                <td class="px-6 py-4">Corporate</td>
                <td class="px-6 py-4">02-09-2025</td>
                <td class="px-6 py-4">
                  <span class="bg-yellow-100 text-yellow-700 px-3 py-1 rounded-full text-xs">
                    Pending
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

    </section>
  </main>
</div>

<!-- Flowbite -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.5.2/flowbite.min.js"></script>

<!-- Lucide Init -->
<script>
  lucide.createIcons();
</script>

</body>
</html>
