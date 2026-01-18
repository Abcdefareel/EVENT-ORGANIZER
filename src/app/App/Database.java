package app.App;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class Database {
    private final String url = "jdbc:mysql://localhost:3306/event_organizer";
    private final String user = "root";
    private final String pass = "";

    protected Connection conn;

    public Database() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); 
            conn = DriverManager.getConnection(url, user, pass);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    

    protected PreparedStatement prepare(String sql) throws SQLException {
        return conn.prepareStatement(sql);
    }
}
