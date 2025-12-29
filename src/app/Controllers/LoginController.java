package app.Controllers;

import java.io.IOException;
import app.App.Controller;
import app.Models.LoginModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LoginController extends Controller {

    private LoginModel loginModel;

    public LoginController() {
        this.loginModel = new LoginModel();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        view("login", request, response);
    }

    public void AuthenticateWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validasi input kosong
        if (username == null || password == null || 
            username.isEmpty() || password.isEmpty()) {

            request.setAttribute("error", "Username dan password wajib diisi");
            view("login", request, response);
            return;
        }

        // LOGIN ADMIN
        if (username.equals("admin@gmail.com") && password.equals("admin")) {

            HttpSession session = request.getSession();
            session.setAttribute("admin", username);

            response.sendRedirect(request.getContextPath() + "/dashboard/admin");
            return;
        }

        // LOGIN USER BIASA (DATABASE)
        boolean success = loginModel.checkLogin(username, password);

        if (success) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

            response.sendRedirect(request.getContextPath() + "/");
        } else {
            request.setAttribute("error", "Email atau kata sandi salah");
            view("login", request, response);
        }
    }
}
