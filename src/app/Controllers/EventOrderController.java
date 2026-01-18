package app.Controllers;

import java.io.IOException;

import app.App.Controller;
import app.Models.EventModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class EventOrderController extends Controller {

    private EventModel eventModel;

    public EventOrderController() {
        this.eventModel = new EventModel();
    }

    @Override
    public void IndexWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        view("order-event", request, response);
    }

    public void StoreWEB(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 1. Ambil data dari form berdasarkan atribut 'name' pada input
        String eventName = request.getParameter("eventName");
        String location = request.getParameter("location");
        String eventDate = request.getParameter("eventDate");
        String paket = request.getParameter("package");
        String description = request.getParameter("description");

        boolean hasil = this.eventModel.create(eventName, location, eventDate, paket, description);

        if (hasil) {
            response.sendRedirect(request.getContextPath() + "/event/order");
        } else {
            System.out.println("Data gagal disimpan");
        }

    }

    //  if (hasil) {
    //         // Setelah berhasil daftar, langsung lempar ke halaman riwayat
            
    //     } else {
    //         view("daftar-event", request, response);
    //     }

    // public void SearchWEB(HttpServletRequest request, HttpServletResponse response) throws IOException {
    //     String query = request.getParameter("q");
    //     response.setContentType("application/json");
    //     response.setCharacterEncoding("UTF-8");

    //     if (query == null || query.trim().isEmpty()) {
    //         response.getWriter().write("[]");
    //         return;
    //     }

    //     java.util.List<String> suggestions = this.eventModel.searchEventName(query);

    //     StringBuilder json = new StringBuilder("[");
    //     for (int i = 0; i < suggestions.size(); i++) {
    //         json.append("\"").append(suggestions.get(i).replace("\"", "\\\"")).append("\"");
    //         if (i < suggestions.size() - 1) {
    //             json.append(",");
    //         }
    //     }
    //     json.append("]");

    //     response.getWriter().write(json.toString());
    // }

}
