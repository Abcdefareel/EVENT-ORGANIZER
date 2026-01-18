<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %> <%@ include file="partials/header.jsp" %>

<form
  action="${pageContext.request.contextPath}/event/order/submit"
  method="POST"
>
  <main class="max-w-7xl mx-auto px-4 py-12">
    <div class="mb-10 pt-16">
      <h1 class="text-3xl font-bold tracking-tight text-slate-900">
        Buat Event Baru
      </h1>
      <p class="text-slate-500 mt-2">
        Isi detail di bawah untuk mulai merencanakan momen spesial Anda.
      </p>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-12">
      <div class="lg:col-span-2 space-y-8">
        <section
          class="bg-white p-8 rounded-3xl shadow-sm border border-slate-100"
        >
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label class="block mb-2 text-sm font-semibold text-slate-700"
                >Nama Event</label
              >
              <div class="relative">
                <div
                  class="absolute inset-y-0 start-0 flex items-center ps-3.5 pointer-events-none"
                >
                  <i data-lucide="type" class="w-4 h-4 text-slate-400"></i>
                </div>
                <input
                  type="text"
                  name="eventName"
                  id="event-name"
                  class="bg-slate-50 border border-slate-200 text-sm rounded-xl focus:ring-indigo-500 focus:border-indigo-500 block w-full ps-10 p-3"
                  placeholder="Contoh: Wedding Sarah & Adi"
                  required
                  autocomplete="off"
                  oninput="fetchSuggestions(this.value)"
                />
                <!-- Autocomplete Dropdown -->
                <div
                  id="suggestions"
                  class="hidden absolute z-50 w-full bg-white border border-slate-200 rounded-xl shadow-xl mt-1 max-h-60 overflow-y-auto"
                ></div>
              </div>
            </div>

            <div>
              <label class="block mb-2 text-sm font-semibold text-slate-700"
                >Lokasi Event</label
              >
              <div class="relative">
                <div
                  class="absolute inset-y-0 start-0 flex items-center ps-3.5 pointer-events-none"
                >
                  <i data-lucide="map-pin" class="w-4 h-4 text-slate-400"></i>
                </div>
                <select
                  name="location"
                  id="location"
                  class="bg-slate-50 border border-slate-200 text-sm rounded-xl focus:ring-indigo-500 focus:border-indigo-500 block w-full ps-10 p-3"
                  required
                >
                  <option value="" selected disabled>Pilih Lokasi</option>
                  <option value="Jakarta">Jakarta (Hotel/Outdoor)</option>
                  <option value="Bandung">Bandung (Villa/Resort)</option>
                  <option value="Bali">Bali (Beachfront)</option>
                  <option value="Lainnya">Lainnya</option>
                </select>
              </div>
            </div>

            <div>
              <label class="block mb-2 text-sm font-semibold text-slate-700"
                >Tanggal Event</label
              >
              <div class="relative">
                <div
                  class="absolute inset-y-0 start-0 flex items-center ps-3.5 pointer-events-none"
                >
                  <i data-lucide="calendar" class="w-4 h-4 text-slate-400"></i>
                </div>
                <input
                  type="date"
                  name="eventDate"
                  id="event-date"
                  class="bg-slate-50 border border-slate-200 text-sm rounded-xl focus:ring-indigo-500 focus:border-indigo-500 block w-full ps-10 p-3"
                  required
                />
              </div>
            </div>

            <div class="md:col-span-2 mt-4">
              <label class="block mb-4 text-sm font-semibold text-slate-700"
                >Pilih Paket Event</label
              >
              <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                <label
                  class="relative flex flex-col p-5 bg-white border border-slate-200 rounded-2xl cursor-pointer hover:border-indigo-300 transition-all has-[:checked]:border-indigo-600 has-[:checked]:bg-indigo-50/30"
                >
                  <input
                    type="radio"
                    name="package"
                    value="Silver"
                    class="sr-only"
                    onchange="updateSummary('Silver', 25000000)"
                    required
                  />
                  <span class="font-bold text-slate-900">Silver</span>
                  <span class="text-xs text-slate-500 mt-1">Start from</span>
                  <span class="text-indigo-600 font-semibold mt-2"
                    >Rp 25.000.000</span
                  >
                </label>
                <label
                  class="relative flex flex-col p-5 bg-white border border-slate-200 rounded-2xl cursor-pointer hover:border-indigo-300 transition-all has-[:checked]:border-indigo-600 has-[:checked]:bg-indigo-50/30"
                >
                  <input
                    type="radio"
                    name="package"
                    value="Gold"
                    class="sr-only"
                    onchange="updateSummary('Gold', 50000000)"
                  />
                  <span class="font-bold text-slate-900">Gold</span>
                  <span class="text-xs text-slate-500 mt-1">Start from</span>
                  <span class="text-indigo-600 font-semibold mt-2"
                    >Rp 50.000.000</span
                  >
                </label>
                <label
                  class="relative flex flex-col p-5 bg-white border border-slate-200 rounded-2xl cursor-pointer hover:border-indigo-300 transition-all has-[:checked]:border-indigo-600 has-[:checked]:bg-indigo-50/30"
                >
                  <input
                    type="radio"
                    name="package"
                    value="Platinum"
                    class="sr-only"
                    onchange="updateSummary('Platinum', 75000000)"
                  />
                  <span class="font-bold text-slate-900">Platinum</span>
                  <span class="text-xs text-slate-500 mt-1">Start from</span>
                  <span class="text-indigo-600 font-semibold mt-2"
                    >Rp 75.000.000</span
                  >
                </label>
              </div>
            </div>

            <div class="md:col-span-2">
              <label class="block mb-2 text-sm font-semibold text-slate-700"
                >Deskripsi & Permintaan Tambahan</label
              >
              <textarea
                name="description"
                rows="4"
                class="bg-slate-50 border border-slate-200 text-sm rounded-xl focus:ring-indigo-500 focus:border-indigo-500 block w-full p-3"
                placeholder="Ceritakan detail konsep event Anda..."
              ></textarea>
            </div>
          </div>
        </section>
      </div>

      <div class="lg:col-span-1">
        <div
          class="bg-white p-8 rounded-3xl shadow-sm border border-slate-100 sticky top-24"
        >
          <h3 class="text-lg font-bold mb-6 flex items-center gap-2">
            <i data-lucide="shopping-bag" class="w-5 h-5 text-indigo-600"></i>
            Ringkasan Order
          </h3>

          <div class="space-y-4 mb-8">
            <div class="flex justify-between text-sm">
              <span class="text-slate-500">Paket Terpilih</span>
              <span id="summary-package" class="font-semibold text-slate-900"
                >-</span
              >
            </div>
            <div class="flex justify-between text-sm">
              <span class="text-slate-500">Biaya Paket</span>
              <span id="summary-price" class="font-semibold text-slate-900"
                >Rp 0</span
              >
            </div>
            <div class="flex justify-between text-sm">
              <span class="text-slate-500">Service Fee (2%)</span>
              <span id="summary-fee" class="font-semibold text-slate-900"
                >Rp 0</span
              >
            </div>
            <hr class="border-dashed border-slate-200" />
            <div class="flex justify-between">
              <span class="font-bold text-slate-900">Total Estimasi</span>
              <span id="summary-total" class="font-bold text-indigo-600 text-lg"
                >Rp 0</span
              >
            </div>
          </div>

          <div class="space-y-3">
            <button
              type="submit"
              class="w-full bg-indigo-600 text-white font-bold py-4 rounded-2xl hover:bg-indigo-700 transition-all flex items-center justify-center gap-2 shadow-lg shadow-indigo-100"
            >
              Lanjut ke Payment
              <i data-lucide="arrow-right" class="w-5 h-5"></i>
            </button>
            <p class="text-[10px] text-center text-slate-400 italic">
              *Harga di atas merupakan estimasi awal. Invoice resmi akan
              dikirimkan setelah konsultasi.
            </p>
          </div>
        </div>
      </div>
    </div>
  </main>
</form>

<script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.js"></script>
<script src="https://unpkg.com/lucide@latest"></script>
<script>
  // Inisialisasi Icon Lucide
  lucide.createIcons();

  // Fungsi Update Summary secara Real-time
  function updateSummary(name, price) {
    const fee = price * 0.02;
    const total = price + fee;

    document.getElementById("summary-package").innerText = name;
    document.getElementById("summary-price").innerText =
      "Rp " + price.toLocaleString("id-ID");
    document.getElementById("summary-fee").innerText =
      "Rp " + fee.toLocaleString("id-ID");
    document.getElementById("summary-total").innerText =
      "Rp " + total.toLocaleString("id-ID");
  }

  // Autocomplete Logic
  async function fetchSuggestions(query) {
    const box = document.getElementById("suggestions");
    if (query.length < 2) {
      box.classList.add("hidden");
      return;
    }

    try {
      const res = await fetch(
        "${pageContext.request.contextPath}/event/order/search?q=" + query
      );
      const data = await res.json();

      box.innerHTML = "";
      if (data.length > 0) {
        box.classList.remove("hidden");
        data.forEach((name) => {
          const item = document.createElement("div");
          item.className =
            "px-4 py-3 hover:bg-indigo-50 cursor-pointer text-slate-600 font-medium transition border-b border-slate-50 last:border-0 text-sm";
          item.innerText = name;
          item.onclick = () => {
            document.getElementById("event-name").value = name;
            box.classList.add("hidden");
          };
          box.appendChild(item);
        });
      } else {
        box.classList.add("hidden");
      }
    } catch (err) {
      console.error(err);
    }
  }

  // Close suggestions on click outside
  document.addEventListener("click", (e) => {
    const box = document.getElementById("suggestions");
    const input = document.getElementById("event-name");
    if (!box.contains(e.target) && !input.contains(e.target)) {
      box.classList.add("hidden");
    }
  });
</script>

<%@ include file="partials/footer.jsp" %>
