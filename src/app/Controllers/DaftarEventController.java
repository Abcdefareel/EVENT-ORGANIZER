package app.Controllers;

import java.io.IOException;
import java.sql.ResultSet; // Tambahkan ini
import app.App.Controller;
import app.Models.DaftarEvent;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DaftarEventController extends Controller {
    private DaftarEvent modelDaftar; // Penamaan variabel dirapikan

    public DaftarEventController() {
        this.modelDaftar = new DaftarEvent();
    }   

    // Method untuk menampilkan FORM Pendaftaran
    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
        view("daftar-event", request, response);
    }

    // METHOD BARU: Untuk menampilkan HASIL RIWAYAT
    public void RiwayatWEB(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
        // Ambil semua data dari model
        ResultSet rs = this.modelDaftar.all(); 
        
        // Kirim data ke JSP
        request.setAttribute("mitraList", rs);
        
        // Arahkan ke file JSP riwayat yang kita buat tadi
        view("riwayat-eo", request, response);
    }

    // Method untuk PROSES SIMPAN
    public void StoreWEB(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
        String nama_eo = request.getParameter("nama_eo");
        String nama_ceo = request.getParameter("nama_ceo");
        String wa_ceo = request.getParameter("wa_ceo");
        String harga_paket = request.getParameter("harga_paket");

        boolean hasil = this.modelDaftar.create(nama_eo, nama_ceo, wa_ceo, harga_paket);

        if (hasil) {
            // Setelah berhasil daftar, langsung lempar ke halaman riwayat
            response.sendRedirect(request.getContextPath() + "/event/riwayat-eo");
        } else {
            view("daftar-event", request, response);
        }
    }

    // METHOD PENGHAPUSAN DATA YANG SUDAH DIPERBAIKI
    public void Delete(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
        try {
            // 1. Ambil parameter dari form sebagai String
            String idString = request.getParameter("id");
            
            // 2. Konversi (parse) String tersebut menjadi integer
            int id_eo = Integer.parseInt(idString);

            // 3. Panggil method delete dari model dengan nilai integer
            boolean hasil = this.modelDaftar.delete(id_eo);

            if (!hasil) {
                // Opsional: tambahkan logging jika gagal
                System.out.println("Gagal menghapus data dengan ID: " + id_eo);
            }
        } catch (NumberFormatException e) {
            // Tangani jika parameter 'id_eo' bukan angka yang valid
            System.out.println("Error: Parameter id_eo tidak valid. " + e.getMessage());
        } catch (Exception e) {
            // Tangani error lainnya
            System.out.println("Terjadi kesalahan saat menghapus data: " + e.getMessage());
        }

        // 4. Redirect kembali ke halaman riwayat untuk melihat perubahan
        response.sendRedirect(request.getContextPath() + "/event/riwayat-eo");
    }
}
