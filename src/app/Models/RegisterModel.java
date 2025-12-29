package app.Models;

import app.App.Database;

public class RegisterModel extends Database {
    public RegisterModel(){
        super();
    }


    public boolean create(String first_name, String last_name, String email, String password, String confirm_password) {
        try {
            String sql = "INSERT INTO register (nama_depan, nama_belakang, alamat_email, kata_sandi, konfirmasi_katasandi) VALUES (?, ?, ?, ?, ?)";
            var stmt = prepare(sql);
            stmt.setString(1, first_name);
            stmt.setString(2, last_name);
            stmt.setString(3, email);
            stmt.setString(4, password);
            stmt.setString(5, confirm_password);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("terjadi kesalahan: " + e.getMessage());
            
            return false;    
        }
    }

}
