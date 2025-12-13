package app.Controllers;

import java.io.IOException;
import app.App.Controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class LoginController extends Controller {

    public void showLoginForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        view("login", request, response);
    }

    public void processLogin(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Ambil data dari form berdasarkan atribut 'name' pada input
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // 2. Kirim data yang diterima ke view
        request.setAttribute("submittedUsername", username);
        request.setAttribute("submittedPassword", password);

        // 3. Tampilkan view 'output.jsp'
        view("output", request, response);
    }

    @Override
    public void IndexCLI() {
        System.out.println("This is the command-line index.");
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {}
}
