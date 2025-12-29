package app.Models;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import app.App.Database;

public class LoginModel extends Database {

    public boolean checkLogin(String username, String password) {
        // Query SQL menggunakan placeholder (?) untuk keamanan
        String sql = "SELECT * FROM register WHERE alamat_email = ? AND kata_sandi = ?";
        
        try (PreparedStatement stmt = prepare(sql)) {
            // Mengisi placeholder dengan data dari input
            stmt.setString(1, username);
            stmt.setString(2, password);

            try (ResultSet rs = stmt.executeQuery()) {
                // PENGKONDISIAN:
                // Jika rs.next() bernilai true, artinya ada baris data yang cocok
                if (rs.next()) {
                    return true; // Username & Password cocok
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false; // Tidak ada data cocok atau terjadi error
    }
}