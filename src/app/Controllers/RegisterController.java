package app.Controllers;

import java.io.IOException;

import app.App.Controller;
// import app.Models.RegisterModel;
import app.Models.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class RegisterController extends Controller {

    private UserModel userModel;

    public RegisterController() {
        this.userModel = new UserModel();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        view("register", request, response);
    }

    public void StoreWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 1. Ambil data dari form berdasarkan atribut 'name' pada input
        String first_name = request.getParameter("first_name");
        String last_name = request.getParameter("last_name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirm_password = request.getParameter("confirm_password");

        if (!password.equals(confirm_password)) {
            request.setAttribute("error", "Password tidak valid.");
            view("register", request, response);
            return;
        }

        boolean hasil = this.userModel.create(first_name, last_name, email, password, confirm_password);

        if (hasil) {
            System.out.println("Data berhasil disimpan");
            response.sendRedirect(
                    request.getContextPath() + "/login"
            );
        } else {
            System.out.println("Data gagal disimpan");
            request.setAttribute("error", "Gagal mendaftar. Silakan cek log server atau input data.");
            view("register", request, response);
        }
    }
}
