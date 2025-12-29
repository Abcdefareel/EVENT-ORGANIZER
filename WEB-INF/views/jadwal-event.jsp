<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="partials/header-admin.jsp" %>

    <main class="md:ml-72 p-8 lg:p-12">
      <div
        class="flex flex-col md:flex-row justify-between items-start md:items-center gap-4 mb-10"
      >
        <div>
          <h1 class="text-3xl font-extrabold tracking-tight text-slate-900">
            Kalender & Agenda
          </h1>
          <p class="text-slate-500 mt-1">
            Kelola jadwal event mendatang dan pantau status progresnya.
          </p>
        </div>
        <button
          data-modal-target="event-modal"
          data-modal-toggle="event-modal"
          class="bg-indigo-600 text-white px-6 py-3 rounded-2xl font-bold text-sm hover:bg-indigo-700 transition flex items-center gap-2 shadow-xl shadow-indigo-100"
        >
          <i data-lucide="plus-circle" class="w-5 h-5"></i>
          Buat Event Baru
        </button>
      </div>

      <div
        class="bg-white rounded-[2.5rem] p-8 border border-slate-100 shadow-sm"
      >
        <div class="space-y-4">
          <div
            class="flex flex-col md:flex-row items-center gap-6 p-6 bg-slate-50 rounded-3xl border border-slate-100 transition hover:border-indigo-200 group"
          >
            <div
              class="text-center bg-indigo-600 text-white px-6 py-4 rounded-2xl shadow-lg shadow-indigo-100"
            >
              <p class="text-xs uppercase font-bold opacity-80">Des</p>
              <p class="text-3xl font-black leading-none">20</p>
            </div>
            <div class="flex-1">
              <div class="flex items-center gap-3">
                <h3 class="font-bold text-xl text-slate-900">
                  Wedding David & Clarissa
                </h3>
                <span
                  class="px-3 py-1 bg-amber-100 text-amber-600 text-[10px] font-black uppercase rounded-full"
                  >Processing</span
                >
              </div>
              <p
                class="text-slate-500 text-sm flex items-center gap-2 mt-1 italic"
              >
                <i data-lucide="map-pin" class="w-4 h-4"></i> Grand Hyatt,
                Jakarta
              </p>
            </div>
            <div
              class="flex items-center gap-2 opacity-0 group-hover:opacity-100 transition-opacity"
            >
              <button
                data-modal-target="event-modal"
                data-modal-toggle="event-modal"
                class="p-3 bg-white text-amber-500 rounded-xl hover:bg-amber-50 transition border border-slate-100"
              >
                <i data-lucide="pencil-line" class="w-5 h-5"></i>
              </button>
              <button
                class="p-3 bg-white text-red-500 rounded-xl hover:bg-red-50 transition border border-slate-100"
              >
                <i data-lucide="trash-2" class="w-5 h-5"></i>
              </button>
            </div>
          </div>

          <div
            class="flex flex-col md:flex-row items-center gap-6 p-6 bg-slate-50 rounded-3xl border border-slate-100 transition hover:border-indigo-200 group"
          >
            <div
              class="text-center bg-slate-200 text-slate-500 px-6 py-4 rounded-2xl"
            >
              <p class="text-xs uppercase font-bold">Jan</p>
              <p class="text-3xl font-black leading-none">15</p>
            </div>
            <div class="flex-1">
              <div class="flex items-center gap-3">
                <h3 class="font-bold text-xl text-slate-900">
                  Corporate Gathering PT. Jaya
                </h3>
                <span
                  class="px-3 py-1 bg-emerald-100 text-emerald-600 text-[10px] font-black uppercase rounded-full"
                  >Success</span
                >
              </div>
              <p class="text-slate-500 text-sm flex items-center gap-2 mt-1">
                <i data-lucide="map-pin" class="w-4 h-4"></i> Ballroom
                Ritz-Carlton
              </p>
            </div>
            <div
              class="flex items-center gap-2 opacity-0 group-hover:opacity-100 transition-opacity"
            >
              <button
                data-modal-target="event-modal"
                data-modal-toggle="event-modal"
                class="p-3 bg-white text-amber-500 rounded-xl hover:bg-amber-50 transition border border-slate-100"
              >
                <i data-lucide="pencil-line" class="w-5 h-5"></i>
              </button>
              <button
                class="p-3 bg-white text-red-500 rounded-xl hover:bg-red-50 transition border border-slate-100"
              >
                <i data-lucide="trash-2" class="w-5 h-5"></i>
              </button>
            </div>
          </div>
        </div>
      </div>
    </main>

    <div
      id="event-modal"
      tabindex="-1"
      aria-hidden="true"
      class="hidden overflow-y-auto overflow-x-hidden fixed top-0 right-0 left-0 z-50 justify-center items-center w-full md:inset-0 h-[calc(100%-1rem)] max-h-full"
    >
      <div class="relative p-4 w-full max-w-2xl max-h-full">
        <div
          class="relative bg-white rounded-[2.5rem] shadow-2xl border border-slate-100"
        >
          <div
            class="flex items-center justify-between p-8 border-b border-slate-50"
          >
            <div>
              <h3 class="text-2xl font-black text-slate-900">Detail Event</h3>
              <p class="text-sm text-slate-400 mt-1">
                Kelola informasi dan status progres event.
              </p>
            </div>
            <button
              type="button"
              class="text-slate-400 bg-transparent hover:bg-slate-100 hover:text-slate-900 rounded-2xl text-sm w-10 h-10 ms-auto inline-flex justify-center items-center transition"
              data-modal-hide="event-modal"
            >
              <i data-lucide="x" class="w-6 h-6"></i>
            </button>
          </div>
          <form action="#" class="p-8">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="md:col-span-2">
                <label
                  class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400"
                  >Nama Event</label
                >
                <input
                  type="text"
                  class="bg-slate-50 border border-slate-200 text-slate-900 text-sm rounded-2xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-4 transition"
                  placeholder="Contoh: Wedding Sarah & Ali"
                  required
                />
              </div>
              <div>
                <label
                  class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400"
                  >Tanggal Event</label
                >
                <input
                  type="date"
                  class="bg-slate-50 border border-slate-200 text-slate-900 text-sm rounded-2xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-4 transition"
                  required
                />
              </div>
              <div>
                <label
                  class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400"
                  >Status Event</label
                >
                <select
                  class="bg-slate-50 border border-slate-200 text-slate-900 text-sm rounded-2xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-4 transition"
                >
                  <option value="planning">Planning (Tahap Awal)</option>
                  <option value="processing">
                    Processing (Sedang Berjalan)
                  </option>
                  <option value="success">Success (Selesai)</option>
                  <option value="canceled">Canceled (Batal)</option>
                </select>
              </div>
              <div class="md:col-span-2">
                <label
                  class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400"
                  >Lokasi / Venue</label
                >
                <input
                  type="text"
                  class="bg-slate-50 border border-slate-200 text-slate-900 text-sm rounded-2xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-4 transition"
                  placeholder="Masukkan Nama Tempat"
                />
              </div>
              <div class="md:col-span-2">
                <label
                  class="block mb-2 text-xs font-bold uppercase tracking-widest text-slate-400"
                  >Catatan Khusus</label
                >
                <textarea
                  rows="3"
                  class="bg-slate-50 border border-slate-200 text-slate-900 text-sm rounded-2xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-4 transition"
                  placeholder="Kebutuhan khusus klien..."
                ></textarea>
              </div>
            </div>
            <div class="flex items-center gap-3 mt-10">
              <button
                type="submit"
                class="flex-1 text-white bg-indigo-600 hover:bg-indigo-700 font-bold rounded-2xl text-sm px-6 py-4 text-center transition shadow-lg shadow-indigo-100"
              >
                Simpan Event
              </button>
              <button
                data-modal-hide="event-modal"
                type="button"
                class="flex-1 py-4 px-6 text-sm font-bold text-slate-500 bg-white rounded-2xl border border-slate-200 hover:bg-slate-50 transition"
              >
                Batal
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.js"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
      lucide.createIcons();

      // Simulasi Delete
      document.querySelectorAll(".text-red-500").forEach((button) => {
        button.addEventListener("click", function () {
          if (confirm("Hapus event ini dari jadwal?")) {
            this.closest(".group").remove();
          }
        });
      });
    </script>
<%@ include file="partials/footer-admin.jsp" %>