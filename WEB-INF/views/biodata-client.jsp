<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map" %>
<%@ include file="partials/header-admin.jsp" %>

<main class="md:ml-72 p-8">
    <div class="flex justify-between items-center mb-8">
        <h1 class="text-2xl font-extrabold">Data Klien</h1>
        <button class="bg-indigo-600 text-white px-6 py-2.5 rounded-xl font-bold text-sm">
            + Klien Manual
        </button>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <%
            // Ambil data dari attribute request
            List<Map<String, Object>> mitraList = (List<Map<String, Object>>) request.getAttribute("mitraList");
            
            if (mitraList != null && !mitraList.isEmpty()) {
                for (Map<String, Object> klien : mitraList) {
        %>
            <div class="bg-white p-8 rounded-[2.5rem] border border-slate-100 shadow-sm text-center group transition hover:-translate-y-2">
                <img
                    src="https://ui-avatars.com/api/?name=<%= klien.get("nama_event") %>&background=random"
                    class="w-20 h-20 rounded-full mx-auto mb-4 border-4 border-slate-50"
                />
                <h4 class="font-bold text-lg"><%= klien.get("nama_event") %></h4>
                <p class="text-xs text-indigo-600 font-bold mb-6"><%= klien.get("paket") %></p>
                
                <div class="flex justify-center gap-3 mb-6">
                    <div class="bg-slate-50 px-4 py-2 rounded-xl text-[10px] font-black uppercase text-slate-400">
                        <%= klien.get("lokasi_event") %>
                    </div>
                    <div class="bg-slate-50 px-4 py-2 rounded-xl text-[10px] font-black uppercase text-slate-400">
                        <%= klien.get("tanggal_event") %>
                    </div>
                </div>

                <a href="detail-client?id=<%= klien.get("id_event") %>" 
                   class="block w-full py-3 bg-slate-900 text-white rounded-2xl text-xs font-bold hover:bg-indigo-600 transition text-center">
                    Detail Profil
                </a>
            </div>
        <% 
                } 
            } else { 
        %>
            <div class="col-span-full text-center py-20">
                <p class="text-gray-400">Tidak ada data klien yang ditemukan.</p>
            </div>
        <% } %>
    </div>
</main>

<script src="https://unpkg.com/lucide@latest"></script>
<script>lucide.createIcons();</script>
</body>
</html>
<%@ include file="partials/footer-admin.jsp" %>