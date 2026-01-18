package app.Config;

import app.App.FrontController.Route;
import app.Controllers.*;
import java.util.HashMap;
import java.util.Map;

public class Routes {

    public static Map<String, Route> get() {
        Map<String, Route> routes = new HashMap<>();

        routes.put("/", new Route(berandaController.class));
        routes.put("/beranda", new Route(berandaController.class));

        routes.put("/login", new Route(LoginController.class));
        routes.put("/login/process", new Route(LoginController.class, "AuthenticateWEB"));

        routes.put("/register", new Route(RegisterController.class));
        routes.put("/register/process", new Route(RegisterController.class, "StoreWEB"));

        // DAFTAR EO
        routes.put("/event/daftar", new Route(DaftarEventController.class));
        routes.put("/event/daftar/submit", new Route(DaftarEventController.class, "StoreWEB"));
        routes.put("/event/search", new Route(DaftarEventController.class, "SearchWEB"));

        routes.put("/event/order", new Route(EventOrderController.class));
        routes.put("/event/order/submit", new Route(EventOrderController.class, "StoreWEB"));
        routes.put("/event/order/search", new Route(EventOrderController.class, "SearchWEB"));

        // JADWAL EVENT
        routes.put("/jadwal/admin", new Route(jadwaleventController.class));
        routes.put("/jadwal/admin/submit", new Route(jadwaleventController.class, "AmbilDanKirimData"));

        // ADMIN
        routes.put("/dashboard/admin", new Route(DashboardController.class));
        routes.put("/dashboard", new Route(DashboardController.class)); // Shortcut ke dashboard
        routes.put("/pendapatan/admin", new Route(pendapatanController.class));
        routes.put("/biodata/admin", new Route(BiodataController.class));

        return routes;
    }
}
