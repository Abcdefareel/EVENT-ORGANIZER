// package app.Models;

// import java.sql.*;
// import java.time.LocalDateTime;
// import java.time.format.DateTimeFormatter;
// import app.App.Database;

// public class PaymentModel extends Database {

//     private final DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

//     public boolean createPayment(
//             int eventId,
//             int userId,
//             String metode,
//             double total,
//             String status,
//             LocalDateTime waktuBayar
//     ) {
//         try {
//             String sql = "INSERT INTO payment_event (event_id, user_id, metode, total, status, waktu_bayar) VALUES (?,?,?,?,?,?)";
//             var stmt = prepare(sql);
//             stmt.setInt(1, eventId);
//             stmt.setInt(2, userId);
//             stmt.setString(3, metode);
//             stmt.setDouble(4, total);
//             stmt.setString(5, status);
//             stmt.setString(6, waktuBayar.format(dtf));
//             return stmt.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }

//     public ResultSet getPaymentById(int id) {
//         try {
//             String sql = "SELECT * FROM payment_event WHERE id = ?";
//             var stmt = prepare(sql);
//             stmt.setInt(1, id);
//             return stmt.executeQuery();
//         } catch (Exception e) {
//             return null;
//         }
//     }

//     public boolean updateStatus(int id, String status) {
//         try {
//             String sql = "UPDATE payment_event SET status = ? WHERE id = ?";
//             var stmt = prepare(sql);
//             stmt.setString(1, status);
//             stmt.setInt(2, id);
//             return stmt.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }

//     public boolean deletePayment(int id) {
//         try {
//             String sql = "DELETE FROM payment_event WHERE id = ?";
//             var stmt = prepare(sql);
//             stmt.setInt(1, id);
//             return stmt.executeUpdate() > 0;
//         } catch (Exception e) {
//             return false;
//         }
//     }
// }
