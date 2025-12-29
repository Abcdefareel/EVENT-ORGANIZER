<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.ResultSet" %>
<%@ include file="partials/header.jsp" %>

<div class="px-4">
    <div class="flex justify-between items-center mb-8">
        <div>
            <h1 class="text-3xl font-bold text-gray-900">Hasil Pendaftaran EO</h1>
            <p class="text-gray-500 mt-1">Data masuk dari formulir kemitraan resmi.</p>
        </div>
    </div>

    <div class="bg-white shadow-sm rounded-[2.5rem] border border-gray-100 overflow-hidden">
        <div class="p-6 border-b border-gray-50 flex justify-between items-center">
            <h3 class="font-bold text-gray-800">Daftar EO Terbaru</h3>
            <div class="flex gap-2">
                <span class="bg-indigo-50 text-indigo-700 px-4 py-1.5 rounded-full text-xs font-bold">Mitra Aktif</span>
            </div>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-sm text-left">
                <thead class="text-[11px] text-gray-400 uppercase tracking-widest bg-gray-50/50">
                    <tr>
                        <th class="px-6 py-5">Nama Event Organizer</th>
                        <th class="px-6 py-5">CEO / Pemilik</th>
                        <th class="px-6 py-5">WhatsApp</th>
                        <th class="px-6 py-5">Harga Paket</th>
                        <th class="px-6 py-5 text-center">Badge</th>
                        <th class="px-6 py-5 text-right">Aksi</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-50">
                    <% 
                    ResultSet rs = (ResultSet) request.getAttribute("mitraList"); 
                    if (rs != null) { 
                        while (rs.next()) { 
                            double hargaDouble = rs.getDouble("harga_paket"); 
                            long harga = (long) hargaDouble; 
                            String idEo = rs.getString("id_eo");
                            String namaEo = rs.getString("nama_eo");
                            
                            String badgeClass = "";
                            String badgeText = "";

                            if (harga >= 75000000) {
                                badgeClass = "bg-indigo-100 text-indigo-700";
                                badgeText = "Platinum";
                            } else if (harga >= 50000000) {
                                badgeClass = "bg-yellow-100 text-yellow-700";
                                badgeText = "Gold";
                            } else {
                                badgeClass = "bg-gray-100 text-gray-600";
                                badgeText = "Silver";
                            }
                    %>
                    <tr class="hover:bg-gray-50 transition">
                        <td class="px-6 py-5">
                            <div class="font-bold text-gray-900 text-base"><%= namaEo %></div>
                            <div class="text-xs text-gray-400">ID Mitra: #<%= idEo %></div>
                        </td>
                        <td class="px-6 py-5 font-medium text-gray-700">
                            <%= rs.getString("nama_ceo") %>
                        </td>
                        <td class="px-6 py-5">
                            <span class="flex items-center gap-2 text-green-600 font-semibold">
                                <i data-lucide="phone" class="w-3 h-3"></i>
                                <%= rs.getString("wa_ceo") %>
                            </span>
                        </td>
                        <td class="px-6 py-5 font-bold text-gray-900">
                            Rp <%= String.format("%,d", harga) %>
                        </td>
                        <td class="px-6 py-5 text-center">
                            <span class="<%= badgeClass %> px-4 py-1 rounded-full text-[10px] font-extrabold uppercase tracking-tighter">
                                <%= badgeText %>
                            </span>
                        </td>
                        <td class="px-6 py-5">
                            <div class="flex justify-end gap-2">
                                <form action="${pageContext.request.contextPath}/event/detail-eo" method="get" class="inline">
                                    <input type="hidden" name="id" value="<%= idEo %>">
                                    <button type="submit" class="bg-gray-100 hover:bg-gray-200 p-2.5 rounded-xl transition group" title="Lihat Detail">
                                        <i data-lucide="eye" class="w-4 h-4 text-gray-600 group-hover:text-indigo-600"></i>
                                    </button>
                                </form>

                                <form action="${pageContext.request.contextPath}/event/delete" method="post" class="inline" 
                                      onsubmit="return confirm('Apakah Anda yakin ingin menghapus vendor <%= namaEo %>?');">
                                    <input type="hidden" name="id" value="<%= idEo %>">
                                    <button type="submit" class="bg-red-50 hover:bg-red-100 p-2.5 rounded-xl transition group" title="Hapus Vendor">
                                        <i data-lucide="trash-2" class="w-4 h-4 text-red-500 group-hover:text-red-700"></i>
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    <% 
                        } 
                    } else { 
                    %>
                    <tr>
                        <td colspan="6" class="px-6 py-10 text-center text-gray-500 font-medium">
                            <div class="flex flex-col items-center gap-2">
                                <i data-lucide="folder-open" class="w-10 h-10 text-gray-300"></i>
                                <span>Belum ada data pendaftaran EO.</span>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.js"></script>
<script>
    // Inisialisasi ikon Lucide setelah konten dimuat
    lucide.createIcons();
</script>