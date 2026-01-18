<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="id">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Daftar - Eventify</title>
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
        background-color: #f8fafc;
        background-image: radial-gradient(
            circle at 15% 20%,
            #e2e8f0 0%,
            transparent 25%
          ),
          radial-gradient(circle at 85% 80%, #e2e8f0 0%, transparent 30%);
      }
    </style>
  </head>
  <body
    class="bg-gradient-custom min-h-screen flex items-center justify-center p-4 relative overflow-hidden"
  >
    <div class="absolute top-8 right-8 hidden md:block">
      <div
        class="bg-[#534be2] text-white px-5 py-2 rounded-full flex items-center gap-2 text-xs font-bold tracking-wide shadow-lg"
      >
        <i data-lucide="award" class="w-4 h-4"></i>
        MITRA RESMI
      </div>
    </div>

    <div
      class="bg-white w-full max-w-lg p-10 rounded-[40px] shadow-2xl shadow-gray-200/50 z-10"
    >
      <div class="flex flex-col items-center mb-8">
        <div class="flex items-center gap-3 mb-6">
          <div class="bg-[#534be2] p-2 rounded-xl shadow-md">
            <i data-lucide="layout-grid" class="w-6 h-6 text-white"></i>
          </div>
          <h1 class="text-2xl font-extrabold tracking-tight text-gray-900">
            EVENTIFY.
          </h1>
        </div>
        <h2 class="text-3xl font-bold text-gray-900">Buat Akun Baru</h2>
        <p class="text-gray-500 mt-2 text-sm text-center">
          Bergabunglah dengan platform manajemen event terbaik.
        </p>
      </div>
      <%-- Cek apakah ada pesan error di request --%> <% if
      (request.getAttribute("error") != null) { %>
      <div
        id="alert-error"
        class="flex items-center p-4 mb-4 text-red-800 rounded-xl bg-red-50 border border-red-200"
        role="alert"
      >
        <svg
          class="flex-shrink-0 w-4 h-4"
          aria-hidden="true"
          xmlns="http://www.w3.org/2000/svg"
          fill="currentColor"
          viewBox="0 0 20 20"
        >
          <path
            d="M10 .5a9.5 9.5 0 1 0 9.5 9.5A9.51 9.51 0 0 0 10 .5ZM9.5 4a1.5 1.5 0 1 1 0 3 1.5 1.5 0 0 1 0-3ZM12 15H8a1 1 0 0 1 0-2h1v-3H8a1 1 0 0 1 0-2h2a1 1 0 0 1 1 1v4h1a1 1 0 0 1 0 2Z"
          />
        </svg>
        <div class="ms-3 text-sm font-medium">
          <%= request.getAttribute("error") %>
        </div>
        <button
          type="button"
          class="ms-auto -mx-1.5 -my-1.5 bg-red-50 text-red-500 rounded-lg focus:ring-2 focus:ring-red-400 p-1.5 hover:bg-red-200 inline-flex items-center justify-center h-8 w-8"
          data-dismiss-target="#alert-error"
          aria-label="Close"
        >
          <span class="sr-only">Close</span>
          <svg
            class="w-3 h-3"
            aria-hidden="true"
            xmlns="http://www.w3.org/2000/svg"
            fill="none"
            viewBox="0 0 14 14"
          >
            <path
              stroke="currentColor"
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"
            />
          </svg>
        </button>
      </div>
      <% } %>
      <form
        action="${pageContext.request.contextPath}/register/process"
        method="post"
        class="space-y-4"
      >
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <input
              type="text"
              id="first_name"
              name="first_name"
              class="bg-white border border-gray-200 text-gray-900 text-sm rounded-xl focus:ring-[#534be2] focus:border-[#534be2] block w-full p-4 placeholder-gray-400"
              placeholder="Nama Depan"
              required
            />
          </div>
          <div>
            <input
              type="text"
              id="last_name"
              name="last_name"
              class="bg-white border border-gray-200 text-gray-900 text-sm rounded-xl focus:ring-[#534be2] focus:border-[#534be2] block w-full p-4 placeholder-gray-400"
              placeholder="Nama Belakang"
              required
            />
          </div>
        </div>

        <div>
          <input
            type="email"
            id="email"
            name="email"
            ;
            class="bg-white border border-gray-200 text-gray-900 text-sm rounded-xl focus:ring-[#534be2] focus:border-[#534be2] block w-full p-4 placeholder-gray-400"
            placeholder="Alamat Email"
            required
          />
        </div>

        <div>
          <input
            type="password"
            id="password"
            name="password"
            class="bg-white border border-gray-200 text-gray-900 text-sm rounded-xl focus:ring-[#534be2] focus:border-[#534be2] block w-full p-4 placeholder-gray-400"
            placeholder="Kata Sandi"
            required
          />
        </div>

        <div>
          <input
            type="password"
            id="confirm_password"
            name="confirm_password"
            class="bg-white border border-gray-200 text-gray-900 text-sm rounded-xl focus:ring-[#534be2] focus:border-[#534be2] block w-full p-4 placeholder-gray-400"
            placeholder="Konfirmasi Kata Sandi"
            required
          />
        </div>

        <button
          type="submit"
          class="w-full text-white bg-[#534be2] hover:bg-[#4138c2] focus:ring-4 focus:outline-none focus:ring-purple-300 font-bold rounded-xl text-md px-5 py-4 text-center transition-all duration-200 transform hover:-translate-y-1 mt-2"
        >
          Daftar Sekarang
        </button>
      </form>

      <div class="mt-8 text-center">
        <p class="text-sm text-gray-500 font-medium">
          Sudah punya akun?
          <a
            href="${pageContext.request.contextPath}/login"
            class="text-[#534be2] font-bold hover:underline"
            >Masuk di sini</a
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
