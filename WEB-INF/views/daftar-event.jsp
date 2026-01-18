<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>  
<%@ include file="partials/header.jsp" %>
    <main class="max-w-3xl mx-auto px-6 py-16">      
      <div class="text-center mb-12 mt-32">        
        <h1 class="text-4xl font-extrabold tracking-tight text-slate-900 sm:text-5xl">          
          Daftarkan EO Anda        
        </h1>        
        <p class="text-slate-500 mt-4 text-lg">          
          Lengkapi data untuk bergabung sebagai mitra resmi kami.        
        </p>      
      </div>

      <!-- FORM -->      
      <form action="${pageContext.request.contextPath}/event/daftar/submit" method="post" class="space-y-6">
        <!-- INFORMASI DASAR -->        
        <div class="bg-white p-8 rounded-[2rem] border border-slate-100 shadow-sm space-y-6">          
          <h3 class="text-lg font-bold flex items-center gap-2 mb-4">            
            <i data-lucide="user-check" class="text-indigo-600 w-5 h-5"></i>            
            Informasi Dasar          
          </h3>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-5">            
            <div class="md:col-span-2">              
              <label class="block mb-2 text-xs font-bold uppercase tracking-wider text-slate-400">                
                Nama Event Organizer              
              </label>              
              <input type="text" id="nama_eo" name="nama_eo"                
                class="w-full bg-slate-50 border-slate-200 rounded-xl p-4 focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 transition border"                
                placeholder="Masukkan nama bisnis" required />            
            </div>

            <div>              
              <label class="block mb-2 text-xs font-bold uppercase tracking-wider text-slate-400">                
                Nama CEO / Pemilik              
              </label>              
              <input type="text" id="nama_ceo" name="nama_ceo"                
                class="w-full bg-slate-50 border-slate-200 rounded-xl p-4 focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 transition border"                
                placeholder="Nama lengkap" required />            
            </div>

            <div>              
              <label class="block mb-2 text-xs font-bold uppercase tracking-wider text-slate-400">                
                WhatsApp CEO              
              </label>              
              <input type="tel" id="wa_ceo" name="wa_ceo"                
                class="w-full bg-slate-50 border-slate-200 rounded-xl p-4 focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 transition border"                
                placeholder="0812xxxx" required />            
            </div>          
          </div>        
        </div>

        <!-- PAKET & KATEGORI -->        
        <div class="bg-white p-8 rounded-[2rem] border border-slate-100 shadow-sm space-y-6">          
          <h3 class="text-lg font-bold flex items-center gap-2 mb-4">            
            <i data-lucide="badge-dollar-sign" class="text-indigo-600 w-5 h-5"></i>            
            Paket & Kategori          
          </h3>

          <div>            
            <label class="block mb-2 text-xs font-bold uppercase tracking-wider text-slate-400">              
              Harga Paket Dimulai Dari            
            </label>

            <div class="relative">              
              <span class="absolute inset-y-0 left-0 flex items-center pl-4 font-bold text-slate-400">                
                Rp              
              </span>              
              <input type="number" id="priceInput" name="harga_paket" oninput="updateTier()"                
                class="w-full bg-slate-50 border-slate-200 rounded-xl p-4 pl-12 focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 transition border font-mono text-lg"                
                placeholder="Contoh: 2000000" required />            
            </div>

            <p class="text-[11px] text-slate-400 mt-3 leading-relaxed">              
              Sistem akan menentukan badge mitra Anda: <br />              
              • 2jt - < 50jt: <b>Silver</b> |              
              • 50jt - < 75jt: <b>Gold</b> |              
              • > 75jt: <b>Platinum</b>            
            </p>          
          </div>

          <!-- CARD TIER -->          
          <div id="tierCard" class="hidden transform transition-all duration-500">            
            <div id="tierBg" class="p-6 rounded-2xl flex items-center justify-between border-2">              
              <div class="flex items-center gap-4">                
                <div id="tierIconContainer" class="p-3 bg-white rounded-xl shadow-sm">                  
                  <i data-lucide="award" id="tierIcon" class="w-6 h-6"></i>                
                </div>                
                <div>                  
                  <p class="text-[10px] font-black uppercase tracking-[0.2em] opacity-70">                    
                    Status Kemitraan                  
                  </p>                  
                  <h4 id="tierText" class="text-xl font-extrabold italic tracking-tight">                    
                    SILVER PARTNER                  
                  </h4>                
                </div>              
              </div>            
            </div>          
          </div>

          <button type="submit"            
            class="w-full bg-indigo-600 text-white font-extrabold py-5 rounded-2xl hover:bg-indigo-700 hover:-translate-y-1 transition-all shadow-xl shadow-indigo-100 flex items-center justify-center gap-3">            
            Daftarkan EO Sekarang            
            <i data-lucide="arrow-right-circle" class="w-6 h-6"></i>          
          </button>      
        </div>
      </form>    
    </main>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.js"></script>    
    <script src="https://unpkg.com/lucide@latest"></script>    
    <script>      
      lucide.createIcons();

      function updateTier() {        
        const price = parseFloat(document.getElementById("priceInput").value);        
        const tierCard = document.getElementById("tierCard");        
        const tierBg = document.getElementById("tierBg");        
        const tierText = document.getElementById("tierText");        
        const tierIcon = document.getElementById("tierIcon");        
        const tierIconContainer = document.getElementById("tierIconContainer");

        if (!price || price < 2000000) {          
          tierCard.classList.add("hidden");          
          return;        
        }

        tierCard.classList.remove("hidden");

        if (price >= 2000000 && price < 50000000) {          
          // SILVER LOGIC          
          tierText.innerText = "SILVER PARTNER";          
          tierBg.className =            
            "p-6 rounded-2xl flex items-center justify-between border-2 border-slate-200 bg-slate-50";          
          tierText.className =            
            "text-xl font-extrabold italic tracking-tight text-slate-600";          
          tierIconContainer.className =            
            "p-3 bg-white rounded-xl shadow-sm text-slate-400";        
        } else if (price >= 50000000 && price < 75000000) {          
          // GOLD LOGIC          
          tierText.innerText = "GOLD PARTNER";          
          tierBg.className =            
            "p-6 rounded-2xl flex items-center justify-between border-2 border-amber-200 bg-amber-50";          
          tierText.className =            
            "text-xl font-extrabold italic tracking-tight text-amber-600";          
          tierIconContainer.className =            
            "p-3 bg-white rounded-xl shadow-sm text-amber-500";        
        } else if (price >= 75000000) {          
          // PLATINUM LOGIC          
          tierText.innerText = "PLATINUM PARTNER";          
          tierBg.className =            
            "p-6 rounded-2xl flex items-center justify-between border-2 border-indigo-200 bg-indigo-50";          
          tierText.className =            
            "text-xl font-extrabold italic tracking-tight text-indigo-700";          
          tierIconContainer.className =            
            "p-3 bg-white rounded-xl shadow-sm text-indigo-600";        
        }

        // Re-render icons after DOM change        
        lucide.createIcons();      
      }    
    </script>    
    <!-- HIDDEN TIER -->    
    <input type="hidden" id="tier" name="tier">
    </div>
    <!-- SUBMIT -->    
    <button type="submit" class="w-full bg-indigo-600 text-white font-extrabold py-5 rounded-2xl hover:bg-indigo-700 hover:-transla