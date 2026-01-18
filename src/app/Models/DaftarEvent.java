package app.Models;

import app.App.Database;
import java.sql.ResultSet;

public class DaftarEvent extends Database {

    public boolean create(String nama_eo, String nama_ceo, String wa_ceo, String harga_paket) {
        try {
            String sql = "INSERT INTO daftar_eo (nama_eo, nama_ceo, wa_ceo, harga_paket) VALUES (?, ?, ?, ?)";
            var stmt = prepare(sql);
            stmt.setString(1, nama_eo);
            stmt.setString(2, nama_ceo);
            stmt.setString(3, wa_ceo);
            stmt.setString(4, harga_paket);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Terjadi kesalahan Simpan: " + e.getMessage());
            return false;
        }
    }

    public ResultSet all() {
        try {
            String sql = "SELECT * FROM daftar_eo ORDER BY id_eo DESC";
            var stmt = prepare(sql);
            return stmt.executeQuery();
        } catch (Exception e) {
            System.out.println("Error ambil daftar EO: " + e.getMessage());
            return null;
        }
    }

    public boolean delete(int id) {
        try {
            String sql = "DELETE FROM daftar_eo WHERE id_eo = ?";
            var stmt = prepare(sql);
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Error hapus EO: " + e.getMessage());
            return false;
        }
    }
}
