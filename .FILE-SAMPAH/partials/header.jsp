<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>EO Premium</title>

<!-- Tailwind -->
<script src="https://cdn.tailwindcss.com"></script>

<!-- Flowbite -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.5.2/flowbite.min.css" rel="stylesheet">

<!-- Lucide -->
<script src="https://unpkg.com/lucide@latest"></script>

<script>
tailwind.config = {
  theme: {
    extend: {
      colors: {
        primary: "#4f46e5",
        secondary: "#9333ea"
      }
    }
  }
}
</script>

<style>
/* underline animation */
.nav-link {
  position: relative;
}
.nav-link::after {
  content: "";
  position: absolute;
  left: 0;
  bottom: -6px;
  width: 0;
  height: 2px;
  background: linear-gradient(to right, #4f46e5, #9333ea);
  transition: width 0.3s ease;
}
.nav-link:hover::after {
  width: 100%;
}

/* click animation */
.nav-link:active {
  transform: scale(0.95);
}
</style>
</head>

<body class="bg-gray-50">

<header class="bg-white border-b-4 border-primary shadow-sm">
  <div class="max-w-7xl mx-auto px-6 py-4 flex items-center justify-between">

    <!-- LOGO -->
    <h1 class="text-xl font-bold text-primary tracking-wide">
      EO Premium
    </h1>

    <!-- NAVIGATION -->
    <nav class="hidden md:flex gap-8 text-gray-700 font-medium">
      <a href= "${pageContext.request.contextPath}/beranda" class="nav-link hover:text-primary transition">
        Beranda
      </a>
      <a href= "${pageContext.request.contextPath}/event/pesan" class="nav-link hover:text-primary transition">
        Order Event
      </a>
      <a href="${pageContext.request.contextPath}/event/pendaftaran" class="nav-link hover:text-primary transition">
        Daftarkan Event
      </a>
      <a href="${pageContext.request.contextPath}/pembayaran" class="nav-link hover:text-primary transition">
        Payment
      </a>
      <a href="${pageContext.request.contextPath}/tentang" class="nav-link hover:text-primary transition">
        tentang kami 
      </a>
    </nav>

    <!-- CTA BUTTON -->
    <a href="/app/login"
      class="bg-gradient-to-r from-primary to-secondary
             text-white px-6 py-2.5 rounded-full font-semibold
             hover:scale-105 active:scale-95 transition-all duration-300
             shadow-md hover:shadow-lg">
      MASUK
    </a>

  </div>
</header>
