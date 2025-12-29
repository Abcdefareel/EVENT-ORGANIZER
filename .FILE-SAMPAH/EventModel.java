package app.Models;

import java.math.BigDecimal;

import app.App.Database;

public class EventModel extends Database {

    public boolean create(
            String namaEO,
            int tahunBerdiri,
            String deskripsi,
            String namaPemilik,
            String email,
            String whatsapp,
            String alamat,
            String paketSilver,
            BigDecimal hargaSilver,
            String paketGold,
            BigDecimal hargaGold,
            String paketPlatinum,
            BigDecimal hargaPlatinum
    ) {
        try {
            String sql = """
            INSERT INTO eo
            (nama_eo, tahun_berdiri, deskripsi, nama_pemilik, email, whatsapp, alamat,
             paket_silver, harga_silver, paket_gold, harga_gold, paket_platinum, harga_platinum)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """;

            var stmt = prepare(sql);
            stmt.setString(1, namaEO);
            stmt.setInt(2, tahunBerdiri);
            stmt.setString(3, deskripsi);
            stmt.setString(4, namaPemilik);
            stmt.setString(5, email);
            stmt.setString(6, whatsapp);
            stmt.setString(7, alamat);
            stmt.setString(8, paketSilver);
            stmt.setBigDecimal(9, hargaSilver);
            stmt.setString(10, paketGold);
            stmt.setBigDecimal(11, hargaGold);
            stmt.setString(12, paketPlatinum);
            stmt.setBigDecimal(13, hargaPlatinum);

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

}

// package app.Models;
// import java.sql.*;
// import java.time.LocalDateTime;
// import java.time.format.DateTimeFormatter;
// import app.App.Database;
// public class EventModel extends Database {
//     private final DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
//     public boolean createEvent(String name, String theme, String location,
//                                LocalDateTime start, LocalDateTime end,
//                                String description, double price) {
//         try {
//             String sql = "INSERT INTO events (nama, temaevent, lokasi, waktumulai, waktuselesai, harga, description) VALUES (?, ?, ?, ?, ?, ?, ?)";
//             var stmt = prepare(sql);
//             stmt.setString(1, name);
//             stmt.setString(2, theme);
//             stmt.setString(3, location);
//             stmt.setString(4, start.format(dtf));
//             stmt.setString(5, end.format(dtf));
//             stmt.setDouble(6, price);
//             stmt.setString(7, description);
//             return stmt.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }
//     public ResultSet getEventById(int id) {
//         try {
//             String sql = "SELECT * FROM events WHERE id = ?";
//             var stmt = prepare(sql);
//             stmt.setInt(1, id);
//             return stmt.executeQuery();
//         } catch (Exception e) {
//             return null;
//         }
//     }
//     public boolean updateEvent(int id, String name, String theme, String location,
//                                LocalDateTime start, LocalDateTime end,
//                                String description, double price) {
//         try {
//             String sql = "UPDATE events SET nama=?, temaevent=?, lokasi=?, waktumulai=?, waktuselesai=?, harga=?, description=? WHERE id=?";
//             var stmt = prepare(sql);
//             stmt.setString(1, name);
//             stmt.setString(2, theme);
//             stmt.setString(3, location);
//             stmt.setString(4, start.format(dtf));
//             stmt.setString(5, end.format(dtf));
//             stmt.setDouble(6, price);
//             stmt.setString(7, description);
//             stmt.setInt(8, id);
//             return stmt.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }
//     public boolean deleteEvent(int id) {
//         try {
//             String sql = "DELETE FROM events WHERE id = ?";
//             var stmt = prepare(sql);
//             stmt.setInt(1, id);
//             return stmt.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }
// }
