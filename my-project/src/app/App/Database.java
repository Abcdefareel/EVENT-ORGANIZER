package app.App;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class Database {
    private final String url = "jdbc:mysql://localhost:3306/bank_database";
    private final String user = "root";
    private final String pass = "";

    protected Connection conn;

    public Database() {
        try {
            conn = DriverManager.getConnection(url, user, pass);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    protected PreparedStatement prepare(String sql) throws SQLException {
        return conn.prepareStatement(sql);
    }
}
