package app.Controllers;

import java.io.IOException;
import java.sql.ResultSet;
import app.App.Controller;
import app.Models.DaftarEvent;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RiwayatController extends Controller {
    private DaftarEvent modelDaftar;

    public RiwayatController() {
        this.modelDaftar = new DaftarEvent();
    }   

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException { // TAMBAHKAN INI
        // Gunakan modelDaftar yang sudah diinisialisasi di constructor
        ResultSet rs = this.modelDaftar.all(); 
        
        request.setAttribute("mitraList", rs);
        view("riwayat-eo", request, response);
    }
}