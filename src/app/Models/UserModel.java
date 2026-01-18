package app.Models;

import app.App.Database;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserModel extends Database {

    public UserModel() {
        super();
    }
//register
    public boolean create(String first_name, String last_name, String email, String password, String confirm_password) {
        try {
            String sql = "INSERT INTO users (nama_depan, nama_belakang, alamat_email, kata_sandi, id_role) VALUES (?, ?, ?, ?, 3)";
            var stmt = prepare(sql);
            stmt.setString(1, first_name);
            stmt.setString(2, last_name);
            stmt.setString(3, email);
            stmt.setString(4, password);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace(); 
            return false;
        }
    }
//login
    public User checkLogin(String email, String password) {
        String sql = "SELECT * FROM users WHERE alamat_email = ? AND kata_sandi = ?";

        try (PreparedStatement stmt = prepare(sql)) {
            stmt.setString(1, email);
            stmt.setString(2, password);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    try {
                        user.setId(rs.getInt("id"));
                        user.setFirstName(rs.getString("nama_depan"));
                        user.setLastName(rs.getString("nama_belakang"));
                        user.setEmail(rs.getString("alamat_email"));
                        user.setRoleId(rs.getInt("id_role"));
                    } catch (SQLException e) {
                        System.out.println("PERINGATAN: Ada kolom yang tidak sesuai, tapi login dilanjutkan.");
                        System.out.println("Detail Error: " + e.getMessage());
                    }
                    return user;
                } else {
                    System.out.println("DEBUG: User tidak ditemukan (Email/Password salah).");
                }
            }
        } catch (SQLException e) {
            System.out.println("DEBUG: Error pada Query SQL.");
            e.printStackTrace();
        }

        return null; 
    }

    // Mengambil semua data user (hasil dari RegisterController)
    public List<User> getAll() {
        List<User> users = new ArrayList<>();

        if (this.conn == null) {
            System.out.println("FATAL ERROR: Koneksi Database NULL! Cek konfigurasi di Database.java (User/Password/Nama DB).");
            return users;
        }

        String sql = "SELECT * FROM users ORDER BY id DESC";

        try (PreparedStatement stmt = prepare(sql); ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                try {
                    User user = new User();
                    try {
                        user.setId(rs.getInt("id"));
                    } catch (SQLException e) {
                        System.out.println("Error kolom ID: " + e.getMessage());
                    }
                    try {
                        user.setFirstName(rs.getString("nama_depan"));
                    } catch (SQLException e) {
                        System.out.println("Error kolom nama_depan: " + e.getMessage());
                    }
                    try {
                        user.setLastName(rs.getString("nama_belakang"));
                    } catch (SQLException e) {
                        System.out.println("Error kolom nama_belakang: " + e.getMessage());
                    }
                    try {
                        user.setEmail(rs.getString("alamat_email"));
                    } catch (SQLException e) {
                        System.out.println("Error kolom alamat_email: " + e.getMessage());
                    }
                    try {
                        user.setRoleId(rs.getInt("id_role"));
                    } catch (SQLException e) {
                        user.setRoleId(3); 
                    }
                    if (user.getRoleId() == 1) {
                        user.setRoleName("Admin");
                    } else {
                        user.setRoleName("User");
                    }

                    users.add(user);
                } catch (Exception e) {
                    System.out.println("Gagal mapping baris user: " + e.getMessage());
                }
            }
        } catch (Exception e) {
            System.out.println("Gagal mengambil data users: " + e.getMessage());
            e.printStackTrace();
        }
        return users;
    }
}
