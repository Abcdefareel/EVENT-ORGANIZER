package app.Controllers;

import java.io.IOException;
import app.App.Controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class BeritaController extends Controller {

    public void detail(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String slug = (String) request.getAttribute("slug");

        request.setAttribute("beritaSlug", slug);
        view("detail_berita", request, response);
    }

    public void detailByCategory(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String category = (String) request.getAttribute("category");
        String slug = (String) request.getAttribute("slug");

        request.setAttribute("kategoriBerita", category);
        request.setAttribute("slugBerita", slug);

        view("detail_berita_by_category", request, response);
    }

    @Override
    public void IndexCLI() {}
    
    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {}
}
