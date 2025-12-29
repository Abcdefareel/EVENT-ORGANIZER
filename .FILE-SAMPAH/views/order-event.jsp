<%@ include file="partials/header.jsp" %>

<section class="py-20">
  <div class="max-w-6xl mx-auto px-6 grid lg:grid-cols-3 gap-10">

    <!-- DETAIL EVENT / EO -->
    <div class="lg:col-span-2 bg-white rounded-3xl shadow-xl p-10 space-y-6">

      <h2 class="text-3xl font-bold">Order Event</h2>

        <!-- IDENTITAS EO -->
        <section>
          <div class="grid md:grid-cols-2 gap-6">
            <h3 class="font-semibold mb-4">Masukkan Nama Event</h3>
            <input placeholder="Nama Event/EO"
              class="input">
            <h3 class="font-semibold mb-4">Masukkan lokasi</h3>
            <input placeholder="lokasi"
              class="input">
              <h3 class="font-semibold mb-4">Masukkan tanggal event</h3>
            <input type="datetime-local"
              class="input">
          </div>
      <br>
      <hr>
      <hr>  
      <!-- PILIH PAKET -->
      <div>
        <br>
        <h3 class="font-semibold mb-4">Pilih Paket</h3>
        <div class="grid md:grid-cols-3 gap-4">

          <label class="cursor-pointer">
            <input type="radio" name="paket" class="hidden peer">
            <div class="p-5 rounded-xl border peer-checked:border-primary peer-checked:bg-primary/10">
              <h4 class="font-semibold">Silver</h4>
              <p class="text-sm text-gray-500">Rp 25.000.000</p>
            </div>
          </label>

          <label class="cursor-pointer">
            <input type="radio" name="paket" class="hidden peer">
            <div class="p-5 rounded-xl border peer-checked:border-primary peer-checked:bg-primary/10">
              <h4 class="font-semibold">Gold</h4>
              <p class="text-sm text-gray-500">Rp 50.000.000</p>
            </div>
          </label>

          <label class="cursor-pointer">
            <input type="radio" name="paket" class="hidden peer">
            <div class="p-5 rounded-xl border peer-checked:border-primary peer-checked:bg-primary/10">
              <h4 class="font-semibold">Platinum</h4>
              <p class="text-sm text-gray-500">Rp 75.000.000</p>
            </div>
          </label>

        </div>
      </div>

      <!-- CATATAN -->
      <div>
        <h3 class="font-semibold mb-3">Deskripsi</h3>
        <textarea rows="4"
          placeholder="Permintaan khusus, tema, rundown, dll"
          class="w-full px-5 py-4 rounded-xl border focus:ring-4 focus:ring-primary/30"></textarea>
      </div>

    </div>

    <!-- RINGKASAN ORDER -->
    <aside class="bg-white rounded-3xl shadow-xl p-8 h-fit space-y-6">

      <h3 class="text-xl font-semibold">Ringkasan Order</h3>

      <div class="space-y-2 text-sm">
        <div class="flex justify-between">
          <span>Paket</span>
          <span>Gold</span>
        </div>
        <div class="flex justify-between">
          <span>Tanggal</span>
          <span>20-08-2025</span>
        </div>
      </div>

      <hr>

      <div class="flex justify-between font-semibold text-lg">
        <span>Total</span>
        <span class="text-primary">Rp 50.000.000</span>
      </div>

      <a href="payment.jsp"
        class="block text-center bg-gradient-to-r from-primary to-secondary text-white py-4 rounded-xl font-semibold">
        Lanjut ke Payment
      </a>

    </aside>

  </div>
</section>

<%@ include file="partials/footer.jsp" %>
