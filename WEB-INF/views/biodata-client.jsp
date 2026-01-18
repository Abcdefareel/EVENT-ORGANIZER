<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="app.Models.User" %>
<%@ include file="partials/header-admin.jsp" %>

<main class="md:ml-72 p-8">
    <div class="flex justify-between items-center mb-8">
        <h1 class="text-2xl font-extrabold">Data Pengguna</h1>
    </div>

    <% if (request.getAttribute("pesan_system") != null) { %>
    <div class="bg-yellow-50 border border-yellow-200 text-yellow-800 px-4 py-3 rounded-xl mb-6 text-center font-bold">
        ⚠️ <%= request.getAttribute("pesan_system") %>
    </div>
    <% } %>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <% 
            try {
            List<User> users = (List<User>) request.getAttribute("users"); 
            if (users != null && !users.isEmpty()) { 
                for (User user : users) { 
                    // Helper untuk menangani nilai null agar tampilan rapi
                    String firstName = user.getFirstName() != null ? user.getFirstName() : "-";
                    String lastName = user.getLastName() != null ? user.getLastName() : "";
                    String email = user.getEmail() != null ? user.getEmail() : "Email tidak tersedia";
                    String roleName = user.getRoleName() != null ? user.getRoleName() : "User";
                    String fullName = (firstName + " " + lastName).trim();
        %>
            <div class="bg-white p-8 rounded-[2.5rem] border border-slate-100 shadow-sm text-center group transition hover:-translate-y-2">
                <img
                    src="https://ui-avatars.com/api/?name=<%= fullName %>&background=random&color=fff"
                    class="w-20 h-20 rounded-full mx-auto mb-4 border-4 border-slate-50"
                />
                <h4 class="font-bold text-lg text-slate-800"><%= fullName %></h4>
                <p class="text-xs text-indigo-600 font-bold mb-6"><%= email %></p>

                <div class="flex justify-center gap-3 mb-6">
                    <div class="bg-slate-50 px-4 py-2 rounded-xl text-[10px] font-black uppercase text-slate-400">
                        Role: <%= roleName %>
                    </div>
                </div>
            </div>
        <% 
                } 
            } else { 
        %>
            <div class="col-span-full text-center py-20">
                <p class="text-gray-400">Tidak ada data pengguna yang ditemukan.</p>
            </div>
        <% } %>
        <%
            } catch (Exception e) {
        %>
            <div class="col-span-full bg-red-100 text-red-700 p-4 rounded-lg font-mono text-sm">
                <strong>ERROR JSP:</strong> <%= e.getMessage() %><br/>
                <pre class="mt-2 whitespace-pre-wrap text-xs"><% e.printStackTrace(new java.io.PrintWriter(out)); %></pre>
            </div>
        <% } %>
    </div>
</main>

<script src="https://unpkg.com/lucide@latest"></script>
<script>lucide.createIcons();</script>
<%@ include file="partials/footer-admin.jsp" %>