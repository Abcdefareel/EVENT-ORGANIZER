package app.Controllers;

import java.io.IOException;
import app.App.Controller;
import app.Models.UserModel;
import app.Models.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LoginController extends Controller {

    private UserModel userModel;

    public LoginController() {
        this.userModel = new UserModel();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        view("login", request, response);
    }

    public void AuthenticateWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Ambil 'email' sesuai name di login.jsp
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validasi input kosong
        if (email == null || password == null
                || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Email dan password wajib diisi");
            view("login", request, response);
            return;
        }

        // Hapus spasi depan/belakang (trim) untuk mencegah error typo
        email = email.trim();

        // LOGIN MENGGUNAKAN DATABASE (UNTUK SEMUA USER & ADMIN)
        User user = userModel.checkLogin(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            // 2. Simpan data user ke session
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("email", user.getEmail());
            session.setAttribute("nama", user.getFirstName());

            // Cek Role untuk Redirect (1 = Admin, 3 = User Biasa)
            // Atau cek berdasarkan email khusus jika role belum di-setup di DB
            // Gunakan variabel 'email' dari input form agar tetap jalan meskipun mapping database (user.getEmail()) bermasalah/null
            if (user.getRoleId() == 1 || email.equals("admin@gmail.com")) {
                session.setAttribute("role", "admin");
                response.sendRedirect(request.getContextPath() + "/dashboard/admin");
            } else {
                session.setAttribute("role", "user");
                response.sendRedirect(request.getContextPath() + "/beranda");
            }
        } else {
            request.setAttribute("error", "Email atau kata sandi salah");
            view("login", request, response);
        }
    }
}
