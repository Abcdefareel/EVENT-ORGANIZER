<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="id">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Eventify</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link
      href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.css"
      rel="stylesheet"
    />
    <link
      href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
      rel="stylesheet"
    />
    <style>
      body {
        font-family: "Inter", sans-serif;
      }
      .bg-gradient-custom {
        background-color: #fdfdfd;
        background-image: radial-gradient(
            circle at 0% 0%,
            #e5e7eb 0%,
            transparent 25%
          ),
          radial-gradient(circle at 100% 70%, #e5e7eb 0%, transparent 35%);
      }
    </style>
  </head>
  <body
    class="bg-gradient-custom min-h-screen flex items-center justify-center p-4 relative overflow-hidden"
  >
    <div class="absolute top-8 right-8 hidden md:block">
      <div
        class="bg-[#534be2] text-white px-5 py-2 rounded-full flex items-center gap-2 text-[10px] font-bold tracking-widest shadow-lg"
      >
        <i data-lucide="award" class="w-4 h-4 text-white"></i>
        MITRA RESMI
      </div>
    </div>

    <div
      class="bg-white w-full max-w-[480px] p-12 rounded-[45px] shadow-2xl shadow-gray-200/60 z-10 border border-gray-50"
    >
      <div class="flex flex-col items-center mb-10">
        <div class="flex items-center gap-3 mb-6">
          <div class="bg-[#534be2] p-2 rounded-xl shadow-lg shadow-indigo-200">
            <i data-lucide="layout-grid" class="w-6 h-6 text-white"></i>
          </div>
          <h1
            class="text-2xl font-extrabold tracking-tight text-gray-900 italic"
          >
            EVENTIFY.
          </h1>
        </div>
        <h2
          class="text-[32px] font-bold text-gray-900 tracking-tight text-center"
        >
          Masuk ke Akun Anda
        </h2>

        <% if (request.getAttribute("error") != null) { %>
        <div
          class="mt-4 p-3 bg-red-50 border border-red-200 text-red-600 text-sm rounded-xl w-full text-center font-medium"
        >
          <%= request.getAttribute("error") %>
        </div>
        <% } %> <% if (request.getAttribute("success") != null) { %>
        <div
          class="mt-4 p-3 bg-green-50 border border-green-200 text-green-600 text-sm rounded-xl w-full text-center font-medium"
        >
          <%= request.getAttribute("success") %>
        </div>
        <% } %>
      </div>

      <form
        action="${pageContext.request.contextPath}/login/process"
        method="post"
        class="space-y-4"
      >
        <div>
          <input
            type="email"
            name="email"
            id="email"
            class="bg-white border border-gray-200 text-gray-900 text-sm rounded-xl focus:ring-[#534be2] focus:border-[#534be2] block w-full p-4 placeholder-gray-400 font-medium"
            placeholder="Email"
          />
        </div>
        <div>
          <input
            type="password"
            name="password"
            id="password"
            class="bg-white border border-gray-200 text-gray-900 text-sm rounded-xl focus:ring-[#534be2] focus:border-[#534be2] block w-full p-4 placeholder-gray-400 font-medium"
            placeholder="Kata Sandi"
          />
        </div>

        <button
          type="submit"
          class="w-full text-white bg-[#534be2] hover:bg-[#4138c2] focus:ring-4 focus:outline-none focus:ring-purple-200 font-bold rounded-2xl text-md px-5 py-4 text-center transition-all duration-300 transform hover:scale-[1.02] active:scale-95 shadow-lg shadow-indigo-100 mt-2"
        >
          Masuk
        </button>
      </form>

      <div class="mt-8 text-center space-y-2">
        <a
          href="#"
          class="text-sm font-semibold text-gray-700 hover:text-black block"
          >Lupa Kata Sandi?</a
        >
        <p class="text-sm text-gray-500 font-medium">
          Belum punya akun?
          <a
            href="${pageContext.request.contextPath}/register"
            class="text-[#534be2] font-bold hover:underline decoration-2 underline-offset-4"
            >Daftar sekarang</a
          >
        </p>
      </div>
    </div>

    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
      lucide.createIcons();
    </script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.js"></script>
  </body>
</html>
