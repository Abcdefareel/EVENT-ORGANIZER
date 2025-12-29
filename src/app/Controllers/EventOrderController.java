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
    throws ServletException, IOException{
         // 1. Ambil data dari form berdasarkan atribut 'name' pada input
         String eventName = request.getParameter("eventName");
         String location = request.getParameter("location");
         String eventDate = request.getParameter("eventDate");
         String paket = request.getParameter("package");
         String description = request.getParameter("description");

         boolean hasil = this.eventModel.create(eventName, location, eventDate, paket, description);

         if (hasil) {
            System.out.println("Data berhasil disimpan");
         } else {
            System.out.println("Data gagal disimpan");
         }
 
    }

}
