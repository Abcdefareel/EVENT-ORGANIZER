// package app.Models;

// import java.sql.*;

// // import app.App.Controller;
// import app.App.Database;

// public class TestimoniModel extends Database {

//     private final Database db = new Database();  // sesuaikan nama class koneksi Anda

//     public boolean createTestimoni(int idEvent, String nama, String isi, int rating) {
//         String sql = "INSERT INTO testimoni_event (id_event, nama, testimoni, rating) VALUES (?, ?, ?, ?)";

//         try (PreparedStatement ps = db.getConn().prepareStatement(sql)) {
//             ps.setInt(1, idEvent);
//             ps.setString(2, nama);
//             ps.setString(3, isi);
//             ps.setInt(4, rating);
//             return ps.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }

//     public ResultSet getTestimoniById(int id) {
//         try {
//             String sql = "SELECT * FROM testimoni_event WHERE id = " + id;
//             PreparedStatement ps = db.getConn().prepareStatement(sql);
//             return ps.executeQuery();
//         } catch (Exception e) {
//             return null;
//         }
//     }

//     public ResultSet getAllTestimoni() {
//         try {
//             String sql = "SELECT * FROM testimoni_event ORDER BY waktu DESC";
//             PreparedStatement ps = db.getConn().prepareStatement(sql);
//             return ps.executeQuery();
//         } catch (Exception e) {
//             return null;
//         }
//     }

//     public boolean updateTestimoni(int id, String isi, int rating) {
//         String sql = "UPDATE testimoni_event SET testimoni = ?, rating = ? WHERE id = ?";

//         try (PreparedStatement ps = db.getConn().prepareStatement(sql)) {
//             ps.setString(1, isi);
//             ps.setInt(2, rating);
//             ps.setInt(3, id);
//             return ps.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }

//     public boolean deleteTestimoni(int id) {
//         try {
//             String sql = "DELETE FROM testimoni_event WHERE id = ?";
//             PreparedStatement ps = db.getConn().prepareStatement(sql);
//             ps.setInt(1, id);
//             return ps.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }
// }
