
# Javark: Dokumentasi Lengkap

**Javark** adalah sebuah framework Model-View-Controller (MVC) sederhana yang dibangun dari dasar menggunakan Java murni dengan Servlet API. Proyek ini dibuat untuk tujuan edukasi, yaitu untuk memahami cara kerja fundamental dari sebuah framework web tanpa bergantung pada pustaka eksternal seperti Spring atau Jakarta EE.

Selamat datang di dokumentasi lengkap Javark. Di sini Anda akan menemukan semua yang Anda butuhkan untuk memulai, dari instalasi hingga membuat fitur baru.

---

## Daftar Isi
1. [Filosofi](#filosofi)
2. [Fitur Utama](#fitur-utama)
3. [Prasyarat](#prasyarat)
4. [Instalasi & Build](#instalasi--build)
5. [Deployment](#deployment)
6. [Panduan Penggunaan Framework](#panduan-penggunaan-framework)
   - [Routing: Mendefinisikan URL](#1-routing-mendefinisikan-url)
   - [Controller: Menangani Logika](#2-controller-menangani-logika)
   - [View: Menampilkan Halaman](#3-view-menampilkan-halaman)
   - [Model: Mengelola Data](#4-model-mengelola-data)
   - [Mode CLI: Eksekusi dari Terminal](#5-mode-cli-eksekusi-dari-terminal)

---

## Filosofi

Framework ini lahir dari gagasan untuk "membuka kotak hitam" dari framework MVC modern. Dengan membangun dari nol, pengguna dapat melihat secara langsung bagaimana sebuah request HTTP diterima, dipetakan ke sebuah controller, data diproses, dan sebuah view ditampilkan kepada pengguna. Fokus utama adalah **pembelajaran**, bukan untuk penggunaan skala produksi yang kompleks.

## Fitur Utama

- **Arsitektur MVC**: Memisahkan dengan jelas antara logika bisnis (`Model`), antarmuka pengguna (`View`), dan kontrol alur aplikasi (`Controller`).
- **Routing Dinamis**: Sistem routing berbasis ekspresi reguler (Regex) yang mampu menangani URL dinamis, seperti `/berita/detail/{slug}`.
- **Tanpa Dependensi Eksternal**: Dibangun murni hanya dengan Java dan Jakarta Servlet API. Anda hanya perlu sebuah Servlet Container seperti Apache Tomcat untuk menjalankannya.
- **Mode Eksekusi CLI**: Kemampuan untuk menjalankan metode controller langsung dari baris perintah, cocok untuk tugas terjadwal (cron job) atau *database seeding*.
- **Konfigurasi Terpusat**: Semua rute (URL) aplikasi didefinisikan secara terpusat dalam satu file (`src/app/Config/Routes.java`) untuk kemudahan pengelolaan.

## Prasyarat

- **Java Development Kit (JDK)**: Versi 11 atau yang lebih baru.
- **Apache Tomcat**: Versi 9 atau yang lebih baru.
- **Pengetahuan Dasar**: Pemahaman tentang Java, HTML, dan konsep dasar web.

## Instalasi & Build

setelah anda clone project ini yang harus dilakukan adalah :

**Untuk Linux/macOS:**
```bash
chmod +x mover.sh
./mover.sh
```

**Untuk Windows:**
```bash
.\mover.bat
```

buat agar vscode mengenali jar :
buat folder .vscode/settings.json

```json
    {
        "java.project.sourcePaths": [
            "src"
        ],
        "java.project.referencedLibraries": [
            "WEB-INF/lib/*.jar"
        ]
    }
```

kalau memakai firebase studio :
buat folder .idx/dev.nix

```nix
    { pkgs, ... }: {
    channel = "stable-24.05";

    packages = [
        pkgs.zulu17
        pkgs.tomcat10
        pkgs.openjdk
        pkgs.wget
        pkgs.shc
        pkgs.gcc
    ];

    env = {
        JAVA_HOME = pkgs.zulu17;
        CATALINA_HOME = "${builtins.getEnv "HOME"}/tomcat-11";
        CATALINA_BASE = "${builtins.getEnv "HOME"}/tomcat-11";
    };



    services.mysql = {
        enable = true;
        package = pkgs.mariadb;
    };

    idx = {
        extensions = [
        # Paket lengkap Java & JSP
        "vscjava.vscode-java-pack"
        "oracle.oracle-java"
        "redhat.java"
        "vscjava.vscode-java-debug"
        "vscjava.vscode-java-dependency"
        "vscjava.vscode-java-test"
        "vscjava.vscode-maven"
        "vscjava.vscode-gradle"

        # JSP Snippets & Syntax
        "ramejsp.jsp-dev-support" # JSP Language Support (snippets + highlighting)
        # Alternatif lain (pilihan opsional):
        # "J0hnMilt0n.vscode-jsp-clone"

        # Tailwind CSS
        "bradlc.vscode-tailwindcss"
        "imgildev.vscode-tailwindcss-snippets"

        # Database connectivity
        "cweijan.vscode-database-client2"
        "formulahendry.vscode-mysql"
        ];
        workspace = {
        onStart = {
            # command = '''
            #   TOMCAT_VERSION=9.0.80
            #   MAJOR=9
            #   TAR=apache-tomcat-$TOMCAT_VERSION.tar.gz
            #   URL=https://archive.apache.org/dist/tomcat/tomcat-$MAJOR/v$TOMCAT_VERSION/bin/$TAR

            #   if [ ! -f bin/catalina.sh ]; then
            #     echo "Download Tomcat $TOMCAT_VERSION..."
            #     wget -q $URL
            #     echo "Extract Here..."
            #     tar -xzf $TAR --strip-components=1 -C .
            #     rm $TAR
            #   fi
            # ''';
        };
        };
    };
    }

```

Untuk membuat file `app.war` yang siap di-deploy, jalankan skrip build yang sesuai dari dalam direktori `my-project`:

**Untuk Linux/macOS:**
```bash
./build.sh
```

**Untuk Windows:**
```bash
.\build.bat
```

Skrip ini akan melakukan dua hal:
1.  Mengkompilasi semua file `.java` dari direktori `src` ke dalam `WEB-INF/classes`.
2.  Membuat file `app.war` dari struktur proyek saat ini.

## Deployment

1.  Pastikan Anda sudah menjalankan skrip `build` dan menghasilkan file `app.war`.
2.  Salin file `app.war` yang baru saja dibuat.
3.  Letakkan file tersebut ke dalam direktori `webapps` di dalam folder instalasi Apache Tomcat Anda.
4.  Jalankan Tomcat (biasanya melalui `startup.sh` atau `startup.bat` di dalam folder `bin` Tomcat).

Tomcat akan secara otomatis mengekstrak dan men-deploy aplikasi Anda. Aplikasi akan dapat diakses melalui URL seperti `http://localhost:8080/app` (nama path `/app` sesuai dengan nama file `.war` Anda).

---

## Panduan Penggunaan Framework

Ini adalah bagian inti dari cara kerja Javark.

### 1. Routing: Mendefinisikan URL

Semua permintaan ke aplikasi Anda pertama kali ditangani oleh `FrontController`, yang kemudian melihat file `src/app/Config/Routes.java` untuk menentukan controller mana yang harus dijalankan.

**Contoh file `Routes.java`:**
```java
package app.Config;
// ... imports

public class Routes {
    public static Map<String, Route> get() {
        Map<String, Route> routes = new HashMap<>();

        // 1. Rute Sederhana
        // URL "/" akan memanggil metode default (IndexWEB) di HomeController
        routes.put("/", new Route(HomeController.class));

        // 2. Rute dengan Metode Spesifik
        // URL "/home/login" akan memanggil metode "showLoginForm" di LoginController
        routes.put("/home/login", new Route(LoginController.class, "showLoginForm"));

        // 3. Rute dengan Parameter Dinamis (Regex)
        // URL "/berita/detail/judul-berita-anda" akan memanggil metode "detail"
        // di BeritaController. Nilai "judul-berita-anda" akan ditangkap.
        routes.put("/berita/detail/{slug}", new Route(BeritaController.class, "detail"));

        return routes;
    }
}
```

### 2. Controller: Menangani Logika

Controller adalah jantung dari aplikasi Anda. Setiap controller harus `extends Controller`.

**Struktur Dasar Controller:**
```java
package app.Controllers;

import java.io.IOException;
import app.App.Controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ContohController extends Controller {

    // Metode untuk menangani request web
    public void namaMetodeAnda(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // a. Mengambil data dari request (misal: form atau parameter URL)
        String nama = request.getParameter("nama"); // Dari form

        // b. Memproses data (misal: menyimpan ke database via Model)
        String pesan = "Halo, " + nama;

        // c. Mengirim data ke View
        request.setAttribute("pesanSelamatDatang", pesan);

        // d. Menampilkan View (file JSP)
        view("nama_file_view", request, response);
    }

    // Metode default jika tidak ada metode spesifik di rute
    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        view("home", request, response);
    }

    // Metode untuk dieksekusi dari Command Line Interface (CLI)
    @Override
    public void IndexCLI() {
        System.out.println("Eksekusi dari CLI berhasil!");
    }
}
```

### 3. View: Menampilkan Halaman

View adalah file `.jsp` yang berada di `WEB-INF/views/`. Tugasnya adalah menampilkan data yang telah disiapkan oleh Controller.

Untuk menampilkan data yang dikirim dari controller, gunakan *Expression Language* (EL) dengan sintaks `${namaAtribut}`.

**Contoh file `WEB-INF/views/contoh_view.jsp`:**
```html
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Halaman Contoh</title>
</head>
<body>
    <h1>Menampilkan Data dari Controller</h1>
    
    <%-- Ini akan mencetak nilai dari atribut "pesanSelamatDatang" --%>
    <p>${pesanSelamatDatang}</p>

    <%-- Menggunakan URL dinamis yang menyertakan path aplikasi --%>
    <a href="${pageContext.request.contextPath}/">Kembali ke Home</a>
</body>
</html>
```

### 4. Model: Mengelola Data

Model bertanggung jawab untuk semua logika bisnis dan interaksi dengan database. Idealnya, controller tidak boleh berbicara langsung dengan database, melainkan harus melalui Model.

**Contoh Konsep `UserModel.java`:**
```java
package app.Models;

import app.App.Database; // Kelas helper untuk koneksi DB
import java.sql.*;

public class UserModel {

    // Contoh metode untuk mendapatkan data pengguna berdasarkan ID
    public User findById(int id) {
        Connection conn = Database.getConnection();
        User user = null;
        try (PreparedStatement stmt = conn.prepareStatement("SELECT * FROM users WHERE id = ?")) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                // Logika untuk membuat objek User dari data ResultSet
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
}
```

### 5. Mode CLI: Eksekusi dari Terminal

Fitur unik Javark adalah kemampuannya untuk menjalankan controller dari baris perintah. Ini diatur oleh file `Main.java` di root proyek.

**Cara Menggunakan:**

1.  Buka terminal atau command prompt.
2.  Pastikan Anda berada di direktori `my-project`.
3.  Kompilasi file `Main.java` dan seluruh proyek.
4.  Jalankan perintah dengan format berikut:

```bash
# Format: java -cp "path/ke/classes:path/ke/jars/*" Main <NamaController> [NamaMetode]

# Contoh: Menjalankan metode default (IndexCLI) di HomeController
java -cp "WEB-INF/classes:WEB-INF/lib/*" Main HomeController

# Contoh: Menjalankan metode spesifik "buatDataDummy" di BeritaController
java -cp "WEB-INF/classes:WEB-INF/lib/*" Main BeritaController buatDataDummy
```

Ini sangat berguna untuk tugas-tugas administratif seperti:
-   Membuat data awal untuk database (*seeding*).
-   Menjalankan tugas pembersihan terjadwal.
-   Melakukan migrasi database.
