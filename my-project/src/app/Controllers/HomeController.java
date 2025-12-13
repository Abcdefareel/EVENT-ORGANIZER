package app.Controllers;

import java.io.IOException;
import app.App.Controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class HomeController extends Controller {

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String welcomeMessage = "Welcome to the Home Page!";
        request.setAttribute("welcome", welcomeMessage);
        view("home", request, response);
    }

    @Override
    public void IndexCLI() {
        System.out.println("This is the command-line index.");
    }
}
