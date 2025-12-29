package app.Controllers;

import java.io.IOException;
import java.math.BigDecimal;

import app.App.Controller;
import app.Models.EventModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class EventController extends Controller {

    private EventModel event;

    public EventController() {
        this.event = new EventModel();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        view("register-event", request, response);
    }

    public void StoreWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String namaEO = request.getParameter("nama_eo");
            String tahunStr = request.getParameter("tahun_berdiri");

            if (namaEO == null || namaEO.isEmpty()
                    || tahunStr == null || tahunStr.isEmpty()) {

                request.setAttribute("error", "Field wajib belum diisi");
                view("register-event", request, response);
                return;
            }

            int tahunBerdiri = Integer.parseInt(tahunStr);

            BigDecimal hargaSilver = new BigDecimal(request.getParameter("harga_silver"));
            BigDecimal hargaGold = new BigDecimal(request.getParameter("harga_gold"));
            BigDecimal hargaPlatinum = new BigDecimal(request.getParameter("harga_platinum"));

            boolean success = event.create(
                    namaEO,
                    tahunBerdiri,
                    request.getParameter("deskripsi"),
                    request.getParameter("nama_pemilik"),
                    request.getParameter("email"),
                    request.getParameter("whatsapp"),
                    request.getParameter("alamat"),
                    request.getParameter("paket_silver"),
                    hargaSilver,
                    request.getParameter("paket_gold"),
                    hargaGold,
                    request.getParameter("paket_platinum"),
                    hargaPlatinum
            );

            if (success) {
                response.sendRedirect("/event/pendaftaran?success=true");
            } else {
                request.setAttribute("error", "Gagal menyimpan data");
                view("register-event", request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Input angka tidak valid");
            view("register-event", request, response);
        }
    }

    @Override
    public void IndexCLI() {
        System.out.println("This is the command-line index.");
    }
}
