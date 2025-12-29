<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="partials/header-admin.jsp" %>

    <main class="md:ml-72 p-8 lg:p-12">
      <header class="mb-10">
        <h1 class="text-3xl font-extrabold tracking-tight text-slate-900">
          Arus Keuangan
        </h1>
        <p class="text-slate-500 mt-1">
          Pantau rincian pendapatan dari klien dan komisi platform.
        </p>
      </header>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-8 mb-10">
        <div
          class="lg:col-span-2 bg-slate-900 p-10 rounded-[3rem] text-white flex flex-col justify-between shadow-2xl shadow-slate-200 relative overflow-hidden"
        >
          <div
            class="absolute top-0 right-0 w-64 h-64 bg-indigo-600/20 rounded-full blur-3xl -mr-20 -mt-20"
          ></div>
          <div class="relative z-10">
            <p
              class="text-slate-400 text-sm font-bold uppercase tracking-widest"
            >
              Total Saldo Tersedia
            </p>
            <h2 class="text-5xl font-black mt-4 tracking-tighter">
              Rp 450.000.000
            </h2>
            <div class="flex gap-6 mt-8">
              <div class="flex items-center gap-2">
                <div class="w-2 h-2 bg-emerald-400 rounded-full"></div>
                <span class="text-xs text-slate-300"
                  >Pendapatan Terverifikasi</span
                >
              </div>
              <div class="flex items-center gap-2">
                <div class="w-2 h-2 bg-indigo-400 rounded-full"></div>
                <span class="text-xs text-slate-300"
                  >Siap ditarik kapan saja</span
                >
              </div>
            </div>
          </div>
          <button
            class="relative z-10 bg-indigo-600 text-white w-full py-5 rounded-2xl font-bold mt-10 hover:bg-indigo-700 transition-all flex items-center justify-center gap-2 shadow-lg shadow-indigo-900/20"
          >
            <i data-lucide="download-cloud" class="w-5 h-5"></i> Tarik Dana ke
            Rekening Utama
          </button>
        </div>

        <div
          class="bg-white p-8 rounded-[3rem] border border-slate-100 shadow-sm flex flex-col"
        >
          <h4 class="font-bold text-slate-900 mb-6 flex items-center gap-2">
            <i data-lucide="credit-card" class="w-5 h-5 text-indigo-600"></i>
            Rekening Tujuan
          </h4>
          <div class="flex-1 space-y-4">
            <div
              class="p-6 bg-slate-50 rounded-[2rem] border border-slate-100 group hover:border-indigo-200 transition-colors"
            >
              <div class="flex items-center gap-4">
                <div
                  class="w-12 h-12 bg-white flex items-center justify-center rounded-2xl text-blue-600 font-black shadow-sm group-hover:bg-blue-600 group-hover:text-white transition-all"
                >
                  BCA
                </div>
                <div class="flex-1">
                  <p class="font-bold text-sm text-slate-900">
                    PT Melodia Event
                  </p>
                  <p class="text-[11px] text-slate-500 mt-0.5 tracking-widest">
                    8820 •••• 1234
                  </p>
                </div>
                <i
                  data-lucide="check-circle-2"
                  class="text-emerald-500 w-5 h-5"
                ></i>
              </div>
            </div>
            <p
              class="text-[10px] text-center text-slate-400 leading-relaxed italic"
            >
              Penarikan dana diproses maksimal 1x24 jam hari kerja sesuai
              ketentuan Eventify.
            </p>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-8 mb-10">
        <div
          class="bg-white p-8 rounded-[2.5rem] border border-slate-100 shadow-sm"
        >
          <div class="flex justify-between items-start mb-6">
            <div class="p-4 bg-emerald-50 text-emerald-600 rounded-2xl">
              <i data-lucide="users-2"></i>
            </div>
            <span
              class="text-[10px] font-black bg-emerald-100 text-emerald-700 px-3 py-1 rounded-full uppercase"
              >Klien Langsung</span
            >
          </div>
          <p class="text-slate-400 text-xs font-bold uppercase tracking-widest">
            Pendapatan Event
          </p>
          <h3 class="text-3xl font-black mt-2 text-slate-900">
            Rp 385.200.000
          </h3>
          <p class="text-[11px] text-slate-500 mt-4 leading-relaxed">
            Dana terkumpul dari pembayaran DP dan pelunasan paket EO oleh klien
            terdaftar.
          </p>
        </div>

        <div
          class="bg-white p-8 rounded-[2.5rem] border border-slate-100 shadow-sm"
        >
          <div class="flex justify-between items-start mb-6">
            <div class="p-4 bg-indigo-50 text-indigo-600 rounded-2xl">
              <i data-lucide="zap"></i>
            </div>
            <span
              class="text-[10px] font-black bg-indigo-100 text-indigo-700 px-3 py-1 rounded-full uppercase"
              >Eventify Bonus</span
            >
          </div>
          <p class="text-slate-400 text-xs font-bold uppercase tracking-widest">
            Komisi & Reward Platform
          </p>
          <h3 class="text-3xl font-black mt-2 text-slate-900">Rp 64.800.000</h3>
          <p class="text-[11px] text-slate-500 mt-4 leading-relaxed">
            Pendapatan tambahan dari insentif mitra Platinum dan cashback vendor
            via Eventify.
          </p>
        </div>
      </div>

      <div
        class="bg-white rounded-[3rem] border border-slate-100 shadow-sm overflow-hidden"
      >
        <div
          class="p-8 border-b border-slate-50 flex justify-between items-center"
        >
          <h3 class="font-bold text-lg text-slate-900">
            Riwayat Pendapatan Terbaru
          </h3>
          <button class="text-indigo-600 text-xs font-bold hover:underline">
            Download Laporan (.pdf)
          </button>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-left border-collapse text-sm">
            <thead
              class="bg-slate-50/50 text-slate-400 uppercase text-[10px] font-black tracking-widest"
            >
              <tr>
                <th class="px-8 py-5 text-indigo-600">Sumber Dana</th>
                <th class="px-8 py-5">Deskripsi Transaksi</th>
                <th class="px-8 py-5">Tanggal</th>
                <th class="px-8 py-5 text-right">Jumlah</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-50 font-medium">
              <tr class="hover:bg-slate-50/50 transition">
                <td class="px-8 py-6">
                  <span
                    class="px-3 py-1 bg-emerald-50 text-emerald-600 rounded-lg text-[10px] font-bold"
                    >Klien</span
                  >
                </td>
                <td class="px-8 py-6">
                  <p class="font-bold text-slate-900">Wedding Sarah & Ali</p>
                  <p class="text-[10px] text-slate-400 mt-0.5 italic">
                    Pelunasan Paket Platinum
                  </p>
                </td>
                <td class="px-8 py-6 text-slate-500">14 Des 2025</td>
                <td class="px-8 py-6 text-right font-black text-slate-900">
                  + Rp 25.000.000
                </td>
              </tr>
              <tr class="hover:bg-slate-50/50 transition">
                <td class="px-8 py-6">
                  <span
                    class="px-3 py-1 bg-indigo-50 text-indigo-600 rounded-lg text-[10px] font-bold"
                    >Eventify</span
                  >
                </td>
                <td class="px-8 py-6">
                  <p class="font-bold text-slate-900">Monthly Partner Bonus</p>
                  <p class="text-[10px] text-slate-400 mt-0.5 italic">
                    Insentif Performa Kuartal 4
                  </p>
                </td>
                <td class="px-8 py-6 text-slate-500">10 Des 2025</td>
                <td class="px-8 py-6 text-right font-black text-indigo-600">
                  + Rp 5.500.000
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </main>

    <script>
      lucide.createIcons();
    </script>

<%@ include file="partials/footer-admin.jsp" %>
