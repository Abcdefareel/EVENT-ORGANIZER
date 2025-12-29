package app.Controllers;

import java.io.IOException;

import app.App.Controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class pendapatanController extends Controller {
    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
        view("pendapatan", request, response);
    }
}

