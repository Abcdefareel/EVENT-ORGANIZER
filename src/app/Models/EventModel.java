package app.Models;

import app.App.Database;
import java.sql.Date;
import java.sql.ResultSet;

public class EventModel extends Database {

    public EventModel() {
        super();
    }

    public boolean create(String eventName, String location, String eventDate, String paket, String description) {
        try {
            String sql = "INSERT INTO order_event (nama_event, lokasi_event, tanggal_event, paket, deskripsi) VALUES (?, ?, ?, ?, ?)";
            var stmt = prepare(sql);
            stmt.setString(1, eventName);
            stmt.setString(2, location);

            if (eventDate == null || eventDate.trim().isEmpty()) {
                stmt.setDate(3, null);
            } else {
                stmt.setDate(3, Date.valueOf(eventDate));
            }

            stmt.setString(4, paket);
            stmt.setString(5, description);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace(); 
            return false;
        }
    }

    public ResultSet all() {
        String sql = "SELECT * FROM order_event ORDER BY id_event DESC";
        try {
            var stmt = prepare(sql);
            return stmt.executeQuery();
        } catch (Exception e) {
            System.out.println("Terjadi kesalahan Ambil Data: " + e.getMessage());
            return null;
        }
    }
}
