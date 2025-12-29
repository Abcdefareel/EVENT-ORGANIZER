<%@ include file="partials/header.jsp" %>

<section class="max-w-6xl mx-auto px-6 py-16 grid lg:grid-cols-3 gap-10">

  <!-- LEFT: FORM PAYMENT -->
  <div class="lg:col-span-2 bg-white rounded-3xl shadow-xl p-10 space-y-10">

    <h2 class="text-3xl font-bold flex items-center gap-3">
      <i data-lucide="credit-card"></i>
      Pembayaran Event
    </h2>

    <!-- METODE PEMBAYARAN -->
    <div>
      <h3 class="font-semibold mb-4">Pilih Metode Pembayaran</h3>

      <div class="grid md:grid-cols-3 gap-4">
        <label class="cursor-pointer">
          <input type="radio" name="payment" class="hidden peer">
          <div class="p-5 rounded-xl border flex items-center gap-3
               peer-checked:border-primary peer-checked:bg-primary/10">
            <i data-lucide="banknote"></i>
            Transfer Bank
          </div>
        </label>

        <label class="cursor-pointer">
          <input type="radio" name="payment" class="hidden peer">
          <div class="p-5 rounded-xl border flex items-center gap-3
               peer-checked:border-primary peer-checked:bg-primary/10">
            <i data-lucide="smartphone"></i>
            E-Wallet
          </div>
        </label>

        <label class="cursor-pointer">
          <input type="radio" name="payment" class="hidden peer">
          <div class="p-5 rounded-xl border flex items-center gap-3
               peer-checked:border-primary peer-checked:bg-primary/10">
            <i data-lucide="credit-card"></i>
            Kartu Kredit
          </div>
        </label>
      </div>
    </div>

    <!-- JENIS PEMBAYARAN -->
    <div>
      <h3 class="font-semibold mb-4">Jenis Pembayaran</h3>
      <div class="flex gap-4">
        <label class="cursor-pointer">
          <input type="radio" name="jenis" class="hidden peer">
          <span class="px-6 py-3 rounded-full border
               peer-checked:bg-primary peer-checked:text-white">
            DP
          </span>
        </label>

        <label class="cursor-pointer">
          <input type="radio" name="jenis" class="hidden peer">
          <span class="px-6 py-3 rounded-full border
               peer-checked:bg-primary peer-checked:text-white">
            Pelunasan
          </span>
        </label>
      </div>
    </div>

    <!-- DATA PEMBAYAR -->
    <div>
      <h3 class="font-semibold mb-4">Data Pembayar</h3>
      <div class="grid md:grid-cols-2 gap-6">
        <input placeholder="Nama Lengkap"
          class="px-5 py-4 rounded-xl border focus:ring-4 focus:ring-primary/30">
        <input placeholder="Email"
          class="px-5 py-4 rounded-xl border focus:ring-4 focus:ring-primary/30">
      </div>
    </div>

    <!-- BUTTON -->
    <button
      class="w-full bg-gradient-to-r from-primary to-secondary text-white
             py-4 rounded-xl text-lg font-semibold flex justify-center gap-3">
      <i data-lucide="lock"></i>
      Bayar Sekarang
    </button>

  </div>

  <!-- RIGHT: RINGKASAN -->
  <aside class="bg-white rounded-3xl shadow-xl p-8 h-fit space-y-6">

    <h3 class="text-xl font-semibold">Ringkasan Pesanan</h3>

    <div class="space-y-3 text-sm">
      <div class="flex justify-between">
        <span>Jenis Event</span>
        <span class="font-medium">Wedding</span>
      </div>
      <div class="flex justify-between">
        <span>Tanggal</span>
        <span class="font-medium">20 Agustus 2025</span>
      </div>
      <div class="flex justify-between">
        <span>Lokasi</span>
        <span class="font-medium">Jakarta</span>
      </div>
    </div>

    <hr>

    <div class="space-y-3 text-sm">
      <div class="flex justify-between">
        <span>Total Biaya</span>
        <span class="font-medium">Rp 50.000.000</span>
      </div>
      <div class="flex justify-between text-primary font-semibold">
        <span>DP (30%)</span>
        <span>Rp 15.000.000</span>
      </div>
    </div>

    <div class="bg-green-50 text-green-700 p-4 rounded-xl flex gap-3 text-sm">
      <i data-lucide="shield-check"></i>
      Pembayaran aman & terenkripsi
    </div>

  </aside>

</section>

<%@ include file="partials/footer.jsp" %>
