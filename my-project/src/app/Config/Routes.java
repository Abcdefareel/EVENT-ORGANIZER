package app.Config;

import java.util.HashMap;
import java.util.Map;

import app.App.FrontController.Route;

import app.Controllers.HomeController;
import app.Controllers.LoginController;
import app.Controllers.BeritaController;

public class Routes {

    public static Map<String, Route> get() {
        Map<String, Route> routes = new HashMap<>();

        routes.put("/", new Route(HomeController.class));
        routes.put("/home", new Route(HomeController.class));
        
        routes.put("/home/login", new Route(LoginController.class, "showLoginForm"));
        routes.put("/login/process", new Route(LoginController.class, "processLogin")); // Rute Baru

        routes.put("/berita/detail/{slug}", new Route(BeritaController.class, "detail"));
        routes.put("/berita/{category}/{slug}", new Route(BeritaController.class, "detailByCategory"));

        return routes;
    }
}
