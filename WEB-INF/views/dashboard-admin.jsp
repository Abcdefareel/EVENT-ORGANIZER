<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="partials/header-admin.jsp" %>

    <main class="md:ml-72 p-8">
      <header class="flex justify-between items-center mb-10">
        <div>
          <h1 class="text-2xl font-extrabold tracking-tight">
            Ringkasan Performa
          </h1>
          <p class="text-slate-500 text-sm">
            Update terakhir: 17 Desember 2025
          </p>
        </div>
        
        <div class="flex items-center gap-4">
          <button 
            data-modal-target="event-modal" 
            data-modal-toggle="event-modal"
            class="bg-indigo-600 hover:bg-indigo-700 text-white px-5 py-2.5 rounded-2xl text-sm font-bold flex items-center gap-2 transition shadow-lg shadow-indigo-200"
          >
            <i data-lucide="plus" class="w-4 h-4"></i> Tambah Event
          </button>

          <div class="bg-indigo-50 px-4 py-2 rounded-full border border-indigo-100 flex items-center gap-2">
            <i data-lucide="award" class="w-4 h-4 text-indigo-600"></i>
            <span class="text-xs font-black text-indigo-700 uppercase">Platinum Partner</span>
          </div>
        </div>
      </header>

      <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-10">
        <div class="bg-white p-6 rounded-[2rem] shadow-sm border border-slate-100">
          <div class="p-3 bg-blue-50 text-blue-600 rounded-xl w-fit mb-4">
            <i data-lucide="calendar-check"></i>
          </div>
          <p class="text-slate-400 text-xs font-bold uppercase tracking-widest">Event Berjalan</p>
          <h4 class="text-3xl font-black mt-1">12</h4>
        </div>
        <div class="bg-white p-6 rounded-[2rem] shadow-sm border border-slate-100">
          <div class="p-3 bg-emerald-50 text-emerald-600 rounded-xl w-fit mb-4">
            <i data-lucide="banknote"></i>
          </div>
          <p class="text-slate-400 text-xs font-bold uppercase tracking-widest">Revenue</p>
          <h4 class="text-3xl font-black mt-1">1.2B</h4>
        </div>
        <div class="bg-white p-6 rounded-[2rem] shadow-sm border border-slate-100">
          <div class="p-3 bg-amber-50 text-amber-600 rounded-xl w-fit mb-4">
            <i data-lucide="star"></i>
          </div>
          <p class="text-slate-400 text-xs font-bold uppercase tracking-widest">Rating</p>
          <h4 class="text-3xl font-black mt-1">4.9</h4>
        </div>
      </div>
    </main>

    <div id="event-modal" tabindex="-1" aria-hidden="true" class="hidden overflow-y-auto overflow-x-hidden fixed top-0 right-0 left-0 z-50 justify-center items-center w-full md:inset-0 h-[calc(100%-1rem)] max-h-full">
        <div class="relative p-4 w-full max-w-md max-h-full">
            <div class="relative bg-white rounded-[2rem] shadow-2xl border border-slate-100">
                <div class="flex items-center justify-between p-6 border-b border-slate-50">
                    <h3 class="text-xl font-bold text-slate-900">Buat Event Baru</h3>
                    <button type="button" class="text-slate-400 bg-transparent hover:bg-slate-100 rounded-lg text-sm w-8 h-8 ms-auto inline-flex justify-center items-center" data-modal-toggle="event-modal">
                        <i data-lucide="x" class="w-5 h-5"></i>
                    </button>
                </div>
                <form action="/simpan-event" method="POST" class="p-6">
                    <div class="grid gap-4 mb-6 grid-cols-2">
                        <div class="col-span-2">
                            <label for="name" class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400">Nama Event</label>
                            <input type="text" name="nama_event" id="name" class="bg-slate-50 border border-slate-100 text-slate-900 text-sm rounded-xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-3" placeholder="Masukkan nama event" required>
                        </div>
                        <div class="col-span-2 sm:col-span-1">
                            <label for="price" class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400">Target Revenue</label>
                            <input type="number" name="revenue" id="price" class="bg-slate-50 border border-slate-100 text-slate-900 text-sm rounded-xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-3" placeholder="Rp 0" required>
                        </div>
                        <div class="col-span-2 sm:col-span-1">
                            <label for="category" class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400">Kategori</label>
                            <select id="category" name="kategori" class="bg-slate-50 border border-slate-100 text-slate-900 text-sm rounded-xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-3">
                                <option value="corporate">Corporate</option>
                                <option value="wedding">Wedding</option>
                                <option value="concert">Concert</option>
                            </select>
                        </div>
                    </div>
                    <button type="submit" class="text-white inline-flex items-center bg-indigo-600 hover:bg-indigo-700 font-bold rounded-2xl text-sm px-5 py-3.5 text-center w-full justify-center transition shadow-lg shadow-indigo-100">
                        <i data-lucide="send" class="w-4 h-4 mr-2"></i> Submit Data Event
                    </button>
                </form>
            </div>
        </div>
    </div>

    <script src="https://unpkg.com/lucide@latest"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.js"></script>
    <script>
      lucide.createIcons();
    </script>
<%@ include file="partials/footer-admin.jsp" %>