package app.Models;

import app.App.Database;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import java.sql.Timestamp;

class User {
    public int id;
    public String username;
    public String name;
    public Timestamp createdAt;
}

public class UserModel extends Database {

    /* =====================
       CREATE
    ====================== */
    public boolean create(String username, String password, String name) {
        try {
            String sql = "INSERT INTO users (username, password, name) VALUES (?, ?, ?)";
            var stmt = prepare(sql);
            stmt.setString(1, username);
            stmt.setString(2, password);
            stmt.setString(3, name);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /* =====================
       READ ALL
    ====================== */
    public List<User> getAll() {
        List<User> users = new ArrayList<>();
        try {
            String sql = "SELECT * FROM users ORDER BY id DESC";
            var stmt = prepare(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                users.add(map(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }

    /* =====================
       READ BY ID
    ====================== */
    public User findById(int id) {
        try {
            String sql = "SELECT * FROM users WHERE id = ?";
            var stmt = prepare(sql);
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return map(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /* =====================
       UPDATE
    ====================== */
    public boolean update(int id, String username, String name) {
        try {
            String sql = "UPDATE users SET username = ?, name = ? WHERE id = ?";
            var stmt = prepare(sql);
            stmt.setString(1, username);
            stmt.setString(2, name);
            stmt.setInt(3, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /* =====================
       UPDATE PASSWORD
    ====================== */
    public boolean updatePassword(int id, String password) {
        try {
            String sql = "UPDATE users SET password = ? WHERE id = ?";
            var stmt = prepare(sql);
            stmt.setString(1, password);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /* =====================
       DELETE
    ====================== */
    public boolean delete(int id) {
        try {
            String sql = "DELETE FROM users WHERE id = ?";
            var stmt = prepare(sql);
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /* =====================
       Mapper ResultSet → Object
    ====================== */
    private User map(ResultSet rs) throws Exception {
        User u = new User();
        u.id = rs.getInt("id");
        u.username = rs.getString("username");
        u.name = rs.getString("name");
        u.createdAt = rs.getTimestamp("created_at");
        return u;
    }
}
