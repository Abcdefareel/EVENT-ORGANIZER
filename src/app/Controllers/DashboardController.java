package app.Controllers;

import java.io.IOException;

import app.App.Controller;
import app.App.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DashboardController extends Controller {
    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
        view("dashboard-admin", request, response);
    }
}
