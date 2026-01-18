package app.Controllers;

import java.io.IOException;
import java.util.List;

import app.App.Controller;
import app.Models.User;
import app.Models.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class BiodataController extends Controller {

    private UserModel userModel;

    public BiodataController() {
        this.userModel = new UserModel();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        List<User> users = userModel.getAll();

  
        System.out.println("DEBUG Biodata: Jumlah user ditemukan = " + (users != null ? users.size() : 0));

        request.setAttribute("users", users);
        view("biodata-client", request, response);
    }
}
