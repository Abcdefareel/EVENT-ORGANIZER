package app.Controllers;

import java.io.IOException;

import app.App.Controller;
import app.Models.PendaftaranEOModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class PendaftaranEventController extends Controller {

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        view("pendaftaranevent", request, response);
    }

    public void StoreWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String namaEO = request.getParameter("nama_eo");
        int tahunBerdiri = Integer.parseInt(request.getParameter("tahun_berdiri"));
        String deskripsi = request.getParameter("deskripsi");

        String namaPemilik = request.getParameter("nama_pemilik");
        String email = request.getParameter("email");
        String whatsapp = request.getParameter("whatsapp");

        String alamat = request.getParameter("alamat");

        String paketSilver = request.getParameter("paket_silver");
        double hargaSilver = Double.parseDouble(request.getParameter("harga_silver"));

        String paketGold = request.getParameter("paket_gold");
        double hargaGold = Double.parseDouble(request.getParameter("harga_gold"));

        String paketPlatinum = request.getParameter("paket_platinum");
        double hargaPlatinum = Double.parseDouble(request.getParameter("harga_platinum"));

        PendaftaranEOModel model = new PendaftaranEOModel();
        boolean success = model.create(
                namaEO,
                tahunBerdiri,
                deskripsi,
                namaPemilik,
                email,
                whatsapp,
                alamat,
                paketSilver,
                hargaSilver,
                paketGold,
                hargaGold,
                paketPlatinum,
                hargaPlatinum
        );

        // 3. Response
        if (success) {
            response.sendRedirect("/pendaftaranevent?success=true");
        } else {
            request.setAttribute("error", "Gagal mendaftarkan Event Organizer");
            view("pendaftaranevent", request, response);
        }
    }
    @Override public void IndexCLI() { System.out.println("This is the command-line index."); }
}
