<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %> <%@ page import="java.sql.ResultSet" %> <%@ include
file="partials/header-admin.jsp" %>

<main class="md:ml-72 p-8">
  <div class="flex justify-between items-center mb-8">
    <h1 class="text-2xl font-extrabold text-gray-800">
      Daftar Event (Data EO)
    </h1>
  </div>

  <div class="relative overflow-x-auto shadow-md sm:rounded-lg bg-white">
    <table class="w-full text-sm text-left text-gray-500">
      <thead class="text-xs text-gray-700 uppercase bg-gray-100">
        <tr>
          <th scope="col" class="px-6 py-3">Nama EO</th>
          <th scope="col" class="px-6 py-3">Nama CEO</th>
          <th scope="col" class="px-6 py-3">WhatsApp</th>
          <th scope="col" class="px-6 py-3">Harga Paket</th>
        </tr>
      </thead>
      <tbody>
        <% try { // Mengambil data yang dikirim dari jadwaleventController
        ResultSet rs = (ResultSet) request.getAttribute("listEO"); boolean
        hasData = false; if (rs != null) { while (rs.next()) { hasData = true;
        %>
        <tr class="bg-white border-b hover:bg-gray-50">
          <td class="px-6 py-4 font-medium text-gray-900 whitespace-nowrap">
            <%= rs.getString("nama_eo") %>
          </td>
          <td class="px-6 py-4"><%= rs.getString("nama_ceo") %></td>
          <td class="px-6 py-4"><%= rs.getString("wa_ceo") %></td>
          <td class="px-6 py-4"><%= rs.getString("harga_paket") %></td>
        </tr>
        <% } } if (!hasData) { %>
        <tr>
          <td colspan="4" class="px-6 py-4 text-center text-gray-500">
            Tidak ada data Event Organizer yang ditemukan.
          </td>
        </tr>
        <% } } catch (Exception e) { %>
        <tr>
          <td colspan="4" class="p-4 text-red-500">
            Error menampilkan data: <%= e.getMessage() %>
          </td>
        </tr>
        <% e.printStackTrace(); } %>
      </tbody>
    </table>
  </div>
</main>

