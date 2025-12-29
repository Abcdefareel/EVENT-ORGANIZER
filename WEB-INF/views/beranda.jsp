<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ include file="partials/header.jsp" %>

    <section class="relative pt-32 pb-20 lg:pt-48 lg:pb-32 overflow-hidden">
      <div class="max-w-screen-xl mx-auto px-4 text-center">
        <span
          class="px-4 py-1.5 rounded-full text-sm font-medium bg-indigo-50 text-indigo-600 border border-indigo-100">
          Solusi Event Masa Kini
        </span>
        <h1 class="mt-8 text-5xl md:text-7xl font-bold tracking-tight text-gray-900 mb-6">
          Wujudkan Event Impian <br /><span class="text-indigo-600">Tanpa Ribet.</span>
        </h1>
        <p class="text-lg text-gray-500 max-w-2xl mx-auto mb-10">
          Platform satu pintu untuk mencari vendor, mengatur jadwal, hingga
          pembayaran aman. Kami membantu Anda menciptakan momen tak terlupakan.
        </p>
        <div class="flex flex-col sm:flex-row justify-center gap-4">
          <a href="#"
            class="px-8 py-4 bg-gray-900 text-white rounded-full font-semibold hover:bg-gray-800 transition flex items-center justify-center">
            Cari Vendor <i data-lucide="arrow-right" class="ml-2 w-5 h-5"></i>
          </a>
          <a href="#"
            class="px-8 py-4 bg-white text-gray-900 border border-gray-200 rounded-full font-semibold hover:bg-gray-50 transition">
            Lihat Portofolio
          </a>
        </div>
      </div>
    </section>

    <section class="py-20 bg-white">
      <div class="max-w-screen-xl mx-auto px-4">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-12">
          <div
            class="group p-8 rounded-3xl border border-gray-100 hover:border-indigo-100 hover:shadow-xl hover:shadow-indigo-50/50 transition-all duration-300">
            <div class="w-12 h-12 bg-indigo-50 rounded-2xl flex items-center justify-center text-indigo-600 mb-6">
              <i data-lucide="calendar"></i>
            </div>
            <h3 class="text-xl font-bold mb-3">Order Event Mudah</h3>
            <p class="text-gray-500 leading-relaxed">
              Pilih paket event sesuai budget dan kebutuhan Anda hanya dalam
              beberapa klik.
            </p>
          </div>
          <div
            class="group p-8 rounded-3xl border border-gray-100 hover:border-indigo-100 hover:shadow-xl hover:shadow-indigo-50/50 transition-all duration-300">
            <div class="w-12 h-12 bg-emerald-50 rounded-2xl flex items-center justify-center text-emerald-600 mb-6">
              <i data-lucide="shield-check"></i>
            </div>
            <h3 class="text-xl font-bold mb-3">Daftar EO Terpercaya</h3>
            <p class="text-gray-500 leading-relaxed">
              Semua mitra Event Organizer telah melalui proses kurasi ketat
              untuk menjamin kualitas.
            </p>
          </div>
          <div
            class="group p-8 rounded-3xl border border-gray-100 hover:border-indigo-100 hover:shadow-xl hover:shadow-indigo-50/50 transition-all duration-300">
            <div class="w-12 h-12 bg-purple-50 rounded-2xl flex items-center justify-center text-purple-600 mb-6">
              <i data-lucide="credit-card"></i>
            </div>
            <h3 class="text-xl font-bold mb-3">Sistem Pembayaran Aman</h3>
            <p class="text-gray-500 leading-relaxed">
              Transaksi transparan dengan berbagai metode pembayaran dan sistem
              invoice otomatis.
            </p>
          </div>
        </div>
      </div>
    </section>

    <section class="py-20 px-4">
      <div class="max-w-5xl mx-auto bg-indigo-600 rounded-[3rem] p-12 text-center text-white relative overflow-hidden">
        <div class="relative z-10">
          <h2 class="text-3xl md:text-4xl font-bold mb-6">
            Siap Membuat Event Luar Biasa?
          </h2>
          <p class="text-indigo-100 mb-10 max-w-xl mx-auto text-lg">
            Bergabunglah dengan ribuan klien yang telah mempercayakan momen
            spesial mereka kepada kami.
          </p>
          <button
            class="bg-white text-indigo-600 px-10 py-4 rounded-full font-bold hover:bg-gray-100 transition shadow-lg">
            Hubungi Kami Sekarang
          </button>
        </div>
        <div class="absolute -top-24 -right-24 w-64 h-64 bg-indigo-500 rounded-full opacity-50"></div>
      </div>
    </section>

    <%@ include file="partials/footer.jsp" %>