<%@ include file="partials/header.jsp" %>

  <section class="py-20">
    <div class="max-w-5xl mx-auto px-6">

      <div class="bg-white rounded-3xl shadow-xl p-10 space-y-12">

        <h2 class="text-3xl font-bold text-center">
          Pendaftaran Event Organizer
        </h2>

        <form action="${pageContext.request.contextPath}/event/pendaftaran/create" method="post" class="space-y-12">

          <!-- ================= IDENTITAS EO ================= -->
          <section>
            <h3 class="text-xl font-semibold mb-6 flex items-center gap-2">
              <i data-lucide="building"></i> Identitas EO
            </h3>

            <div class="grid md:grid-cols-2 gap-6">
              <input type="text" name="nama_eo" placeholder="Nama Event Organizer" class="input" required>

              <input type="number" name="tahun_berdiri" placeholder="Tahun Berdiri" class="input" required min="1900"
                step="1">
            </div>

            <textarea name="deskripsi" rows="4" placeholder="Deskripsi EO & Layanan" class="input mt-6"
              required></textarea>
          </section>

          <!-- ================= DATA PEMILIK ================= -->
          <section>
            <h3 class="text-xl font-semibold mb-6 flex items-center gap-2">
              <i data-lucide="user"></i> Data Pemilik (CEO)
            </h3>

            <div class="grid md:grid-cols-2 gap-6">
              <input type="text" name="nama_pemilik" placeholder="Nama Pemilik" class="input" required>

              <input type="email" name="email" placeholder="Email" class="input" required>

              <input type="text" name="whatsapp" placeholder="Nomor WhatsApp" class="input md:col-span-2" required>
            </div>
          </section>

          <!-- ================= ALAMAT ================= -->
          <section>
            <h3 class="text-xl font-semibold mb-6 flex items-center gap-2">
              <i data-lucide="map-pin"></i> Alamat EO
            </h3>

            <textarea name="alamat" rows="3" placeholder="Alamat Lengkap" class="input" required></textarea>
          </section>

          <!-- ================= PAKET & HARGA ================= -->
          <section>
            <h3 class="text-xl font-semibold mb-6 flex items-center gap-2">
              <i data-lucide="wallet"></i> Paket & Harga
            </h3>

            <div class="grid md:grid-cols-3 gap-6">

              <div class="p-5 border rounded-xl">
                <input type="text" name="paket_silver" placeholder="Nama Paket (Silver)" class="input mb-3" required>

                <input type="number" name="harga_silver" placeholder="Harga" class="input" required min="0" step="0.01">
              </div>

              <div class="p-5 border rounded-xl">
                <input type="text" name="paket_gold" placeholder="Nama Paket (Gold)" class="input mb-3" required>

                <input type="number" name="harga_gold" placeholder="Harga" class="input" required min="0" step="0.01">
              </div>

              <div class="p-5 border rounded-xl">
                <input type="text" name="paket_platinum" placeholder="Nama Paket (Platinum)" class="input mb-3"
                  required>

                <input type="number" name="harga_platinum" placeholder="Harga" class="input" required min="0"
                  step="0.01">
              </div>

            </div>
          </section>

          <!-- ================= SUBMIT ================= -->
          <button type="submit" class="w-full bg-gradient-to-r from-primary to-secondary
                 text-white py-4 rounded-xl text-lg font-semibold
                 flex justify-center gap-2">
            <i data-lucide="send"></i>
            Daftarkan EO
          </button>

        </form>


      </div>

    </div>
  </section>

  <style>
    .input {
      width: 100%;
      padding: 1rem 1.25rem;
      border-radius: 0.75rem;
      border: 1px solid #e5e7eb;
    }

    .input:focus {
      outline: none;
      box-shadow: 0 0 0 4px rgba(91, 43, 224, .2);
    }
  </style>

  <%@ include file="partials/footer.jsp" %>