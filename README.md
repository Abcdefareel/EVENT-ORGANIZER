# Event Organizer Management System

Aplikasi manajemen Event Organizer (EO) berbasis web yang dibangun menggunakan **Javark**, sebuah framework MVC sederhana berbasis Java Servlet tanpa dependensi framework besar (seperti Spring).

## 📋 Fitur Aplikasi

- **Autentikasi**: Login dan Registrasi untuk User dan Admin.
- **Manajemen Event**: Melihat daftar jadwal event yang tersedia.
- **Riwayat**: Melihat riwayat pendaftaran atau event (Mitra/EO).
- **Role Management**: Pemisahan akses antara Admin dan User biasa.
- **MVC Architecture**: Struktur kode rapi menggunakan pola Model-View-Controller.

## 🛠️ Teknologi yang Digunakan

- **Bahasa**: Java (JDK 11+)
- **Web Server**: Apache Tomcat 9/10/11
- **Database**: MySQL / MariaDB
- **Frontend**: JSP (JavaServer Pages), HTML, CSS
- **Build Tool**: Custom Shell/Batch Scripts (Tanpa Maven/Gradle yang kompleks)

## 🚀 Cara Instalasi & Menjalankan

### 1. Prasyarat

Pastikan Anda telah menginstal:

- Java Development Kit (JDK) 11 atau lebih baru.
- Apache Tomcat (Versi 9 ke atas).
- MySQL Database.

### 2. Konfigurasi Database

Pastikan database telah berjalan. Import file SQL (jika ada) atau sesuaikan konfigurasi koneksi database di dalam source code (biasanya di `src/app/App/Database.java` atau `Env.java`).

### 3. Build Project

Gunakan skrip bawaan untuk mengkompilasi kode dan membuat file `.war`.

**Untuk Windows:**

```bash
.\build.bat
```

_Pilih opsi **1** (WEB) untuk build dan deploy otomatis ke Tomcat._

**Untuk Linux/macOS:**

```bash
chmod +x build.sh
./build.sh
```

### 4. Akses Aplikasi

Setelah proses build selesai dan Tomcat berjalan, buka browser dan akses:
`http://localhost:8080/app`
_(Sesuaikan port dan nama context path jika berbeda)_

## 📂 Struktur Proyek

```
EVENT-ORGANIZER/
├── src/
│   └── app/
│       ├── Config/       # Konfigurasi Routing (Routes.java)
│       ├── Controllers/  # Logika Bisnis (Login, Jadwal, dll)
│       ├── Models/       # Akses Database
│       └── App/          # Core Framework (Controller, Database, dll)
├── WEB-INF/
│   ├── views/            # Tampilan (File .jsp)
│   └── lib/              # Library pendukung (.jar)
├── build.bat             # Script Build Windows
├── build.sh              # Script Build Linux/Mac
└── README.md             # Dokumentasi ini
```

## 📝 Catatan Pengembang

Proyek ini menggunakan framework custom "Javark" yang didesain untuk edukasi dan pemahaman dasar arsitektur MVC pada Java Web.

---

### Setup VS Code (Opsional)

Jika menggunakan VS Code, buat file `.vscode/settings.json` agar library dikenali:

```json
{
  "java.project.sourcePaths": ["src"],
  "java.project.referencedLibraries": ["WEB-INF/lib/*.jar"]
}
```
