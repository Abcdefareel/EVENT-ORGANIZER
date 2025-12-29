package app.App;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class Database {
    private final String url = "jdbc:mysql://localhost:3306/eo_premium";
    private final String user = "root";
    private final String pass = "";

    protected Connection conn;

    public Database() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // WAJIB
            conn = DriverManager.getConnection(url, user, pass);
            // System.out.println("Koneksi DB BERHASIL");
        } catch (Exception e) {
            // System.out.println("Koneksi DB GAGAL");
            e.printStackTrace();
        }
    }
    

    protected PreparedStatement prepare(String sql) throws SQLException {
        return conn.prepareStatement(sql);
    }
}
