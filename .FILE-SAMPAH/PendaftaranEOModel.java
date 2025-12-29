package app.Models;

import java.sql.ResultSet;
import app.App.Database;

public class PendaftaranEOModel extends Database {

    public boolean create(
            String namaEO,
            int tahunBerdiri,
            String deskripsi,
            String namaPemilik,
            String email,
            String whatsapp,
            String alamat, 
            String paketSilver,
            double hargaSilver,
            String paketGold,
            double hargaGold,
            String paketPlatinum,
            double hargaPlatinum
    ) {
        try {
            String sql = "INSERT INTO eo (nama_eo, tahun_berdiri, deskripsi, nama_pemilik, email, whatsapp, alamat, paket_silver, harga_silver, paket_gold, harga_gold, paket_platinum, harga_platinum) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            var stmt = prepare(sql);
            stmt.setString(1, namaEO);
            stmt.setInt(2, tahunBerdiri);
            stmt.setString(3, deskripsi);
            stmt.setString(4, namaPemilik);
            stmt.setString(5, email);
            stmt.setString(6, whatsapp);
            stmt.setString(7, alamat);
            stmt.setString(8, paketSilver);
            stmt.setDouble(9, hargaSilver);
            stmt.setString(10, paketGold);
            stmt.setDouble(11, hargaGold);
            stmt.setString(12, paketPlatinum);
            stmt.setDouble(13, hargaPlatinum);

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // // =========================
    // // READ ALL EO
    // // =========================
    // public ResultSet getAllEO() {
    //     try {
    //         String sql = "SELECT * FROM eo";
    //         var stmt = prepare(sql);
    //         return stmt.executeQuery();
    //     } catch (Exception e) {
    //         return null;
    //     }
    // }

    // // =========================
    // // READ BY ID
    // // =========================
    // public ResultSet getEOById(int id) {
    //     try {
    //         String sql = "SELECT * FROM eo WHERE id = ?";
    //         var stmt = prepare(sql);
    //         stmt.setInt(1, id);
    //         return stmt.executeQuery();
    //     } catch (Exception e) {
    //         return null;
    //     }
    // }

    // // =========================
    // // UPDATE EO
    // // =========================
    // public boolean updateEO(
    //         int id,
    //         String namaEO,
    //         String deskripsi,
    //         String whatsapp,
    //         String alamat
    // ) {
    //     try {
    //         String sql = """
    //             UPDATE eo
    //             SET nama_eo = ?, deskripsi = ?, whatsapp = ?, alamat = ?
    //             WHERE id = ?
    //         """;

    //         var stmt = prepare(sql);
    //         stmt.setString(1, namaEO);
    //         stmt.setString(2, deskripsi);
    //         stmt.setString(3, whatsapp);
    //         stmt.setString(4, alamat);
    //         stmt.setInt(5, id);

    //         return stmt.executeUpdate() > 0;

    //     } catch (Exception e) {
    //         return false;
    //     }
    // }

    // // =========================
    // // DELETE EO
    // // =========================
    // public boolean deleteEO(int id) {
    //     try {
    //         String sql = "DELETE FROM eo WHERE id = ?";
    //         var stmt = prepare(sql);
    //         stmt.setInt(1, id);
    //         return stmt.executeUpdate() > 0;
    //     } catch (Exception e) {
    //         return false;
    //     }
    // }
}
