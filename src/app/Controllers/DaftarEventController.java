package app.Controllers;

import java.io.IOException;
import java.sql.ResultSet;

import app.App.Controller;
import app.Models.DaftarEvent;
import app.Models.EventModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DaftarEventController extends Controller {

    private DaftarEvent daftarModel;

    public DaftarEventController() {
        this.daftarModel = new DaftarEvent();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ResultSet rs = daftarModel.all();
        request.setAttribute("eventList", rs);

        view("daftar-event", request, response);
    }

    public void StoreWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nama_eo = request.getParameter("nama_eo");
        String nama_ceo = request.getParameter("nama_ceo");
        String wa_ceo = request.getParameter("wa_ceo");
        String harga_paket = request.getParameter("harga_paket");

        boolean hasil = this.daftarModel.create(nama_eo, nama_ceo, wa_ceo, harga_paket);

        if (hasil) {
            // Setelah berhasil daftar, langsung lempar ke halaman riwayat
            response.sendRedirect(request.getContextPath() + "/event/daftar");
        } else {
            view("daftar-event", request, response);
        }
    }

    // 🔑 DIPANGGIL OLEH jadwaleventController
    // public void SimpanDariEvent(EventModel event) {
    //     daftarModel.create(
    //             event.getNamaEO(),
    //             event.getNamaCEO(),
    //             event.getWaCEO(),
    //             event.getHargaPaket(),
    //             "", // nama_event (default kosong)
    //             "", // tema_event
    //             "0", // id_kategori
    //             "", // alamat_event
    //             "" // deskripsi_event
    //     );
    // }

    // public void SearchWEB(HttpServletRequest request, HttpServletResponse response) throws IOException {
    //     String query = request.getParameter("q");
    //     response.setContentType("application/json");
    //     response.setCharacterEncoding("UTF-8");
    //     if (query == null || query.trim().isEmpty()) {
    //         response.getWriter().write("[]");
    //         return;
    //     }
    //     EventModel model = new EventModel();
    //     java.util.List<String> suggestions = model.searchByName(query);
    //     StringBuilder json = new StringBuilder("[");
    //     for (int i = 0; i < suggestions.size(); i++) {
    //         json.append("\"").append(suggestions.get(i).replace("\"", "\\\"")).append("\"");
    //         if (i < suggestions.size() - 1) {
    //             json.append(",");
    //         }
    //     }
    //     json.append("]");
    //     response.getWriter().write(json.toString());
    // }
}
