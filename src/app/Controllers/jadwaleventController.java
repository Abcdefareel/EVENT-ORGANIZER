package app.Controllers;

import java.io.IOException;
import java.sql.ResultSet;

import app.App.Controller;
import app.Models.DaftarEvent;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class jadwaleventController extends Controller {

    private DaftarEvent daftarModel;

    public jadwaleventController() {
        this.daftarModel = new DaftarEvent();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Ambil data dari model DaftarEvent (tabel daftar_eo)
        ResultSet rs = daftarModel.all();

        // DEBUG: Cek apakah data null
        System.out.println("DEBUG Jadwal: Mengambil data EO... " + (rs != null ? "Berhasil" : "Gagal/Null"));

        // Kirim data ke view dengan nama atribut 'listEO'
        request.setAttribute("listEO", rs);
        view("jadwal-event", request, response);
    }

    // public void AmbilDanKirimData(HttpServletRequest request, HttpServletResponse response)
    //         throws ServletException, IOException {
    //     String namaEO = request.getParameter("nama_eo");
    //     String namaCEO = request.getParameter("nama_ceo");
    //     String waCEO = request.getParameter("wa_ceo");
    //     String hargaPaket = request.getParameter("harga_paket");
    //     EventModel event = new EventModel();
    //     event.setNamaEO(namaEO);
    //     event.setNamaCEO(namaCEO);
    //     event.setWaCEO(waCEO);
    //     event.setHargaPaket(hargaPaket);
    //     event.create(namaEO, namaCEO, waCEO, hargaPaket, "");
    //     DaftarEventController daftar = new DaftarEventController();
    //     daftar.SimpanDariEvent(event);
    //     response.sendRedirect(request.getContextPath() + "/event/daftar");
    // }
}
