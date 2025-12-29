package app.Config;

import app.App.FrontController.Route;
import app.Controllers.BiodataController;
import app.Controllers.DaftarEventController;
import app.Controllers.DashboardController;
import app.Controllers.EventOrderController;
import app.Controllers.LoginController;
import app.Controllers.RegisterController;
import app.Controllers.RiwayatController;
import app.Controllers.berandaController;
import app.Controllers.jadwaleventController;
import app.Controllers.pendapatanController;

import java.util.HashMap;
import java.util.Map;

public class Routes {
    public static Map<String, Route> get() {
        Map<String, Route> routes = new HashMap<>();

        routes.put("/", new Route(berandaController.class));
        routes.put("/beranda", new Route(berandaController.class));

        routes.put("/register", new Route(RegisterController.class));
        routes.put("/register/process", new Route(RegisterController.class, "StoreWEB"));

        routes.put("/login", new Route(LoginController.class));
        routes.put("/login/process", new Route(LoginController.class, "AuthenticateWEB"));
        
        routes.put("/event/order", new Route(EventOrderController.class));
        routes.put("/event/order/submit", new Route(EventOrderController.class, "StoreWEB"));
        
        routes.put("/event/daftar", new Route(DaftarEventController.class));
        routes.put("/event/daftar/submit", new Route(DaftarEventController.class, "StoreWEB"));
        routes.put("/event/delete", new Route(DaftarEventController.class, "Delete"));
       
        routes.put("/event/riwayat-eo", new Route(RiwayatController.class));
        routes.put("/event/riwayat-eo/submit", new Route(RiwayatController.class, "IndexWEB"));
       
        routes.put("/dashboard/admin", new Route(DashboardController.class));

        routes.put("/jadwal/admin", new Route(jadwaleventController.class));

        routes.put("/pendapatan/admin", new Route(pendapatanController.class));
        routes.put("/biodata/admin", new Route(BiodataController.class));
        // routes.put("/event/daftar", new Route(EventOrderController.class));

        // halaman beranda
        // routes.put("/", new Route(HomeController.class));
        // routes.put("/beranda", new Route(HomeController.class));
        
        // routes.put("/event/pesan", new Route(OrderEventController.class));
        
        return routes;
    }
}


// routes.put("/homepage", new Route(HomeController.class));
// routes.put("/dashboard", new Route(DashboardController.class));
// routes.put("/event/pendaftaran", new Route(EventController.class));
// routes.put("/event/pendaftaran/create", new Route(EventController.class, "StoreWEB"));
// routes.put("/home", new Route(HomeController.class));

// routes.put("/login", new Route(LoginController.class, "showLoginForm"));
// routes.put("/login/process", new Route(LoginController.class, "processLogin")); // Rute Baru

// routes.put("/berita/detail/{slug}", new Route(BeritaController.class, "detail"));
// routes.put("/berita/{category}/{slug}", new Route(BeritaController.class, "detailByCategory"));


// routes.put("/pendaftaranevent", new Route(PendaftaranEventController.class));
// routes.put("/pendaftaranevent/create", new Route(PendaftaranEventController.class, "StoreWEB"));

// routes.put("/orderevent", new Route(OrderEventController.class));

// routes.put("/payment", new Route(PaymentController.class));

// routes.put("/tentangkami", new Route(tentangkamiController.class));