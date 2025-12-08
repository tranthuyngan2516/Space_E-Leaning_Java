package com.poly.assignment.services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.poly.assignment.config.DatabaseConnect; 
import com.poly.assignment.entities.User;      

public class UserServices {

    public User findByUsername(String username) {
        String sql = "SELECT * FROM users WHERE username = ?";
        try (Connection connection = DatabaseConnect.dbConnection(); 
             PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, username);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToUser(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return null;
    }

    public List<User> findAll() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                users.add(mapResultSetToUser(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace(); 
        }
        return users;
    }

    public List<User> getUsersByRole(String role) {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role = ?";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, role);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    users.add(mapResultSetToUser(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace(); 
        }
        return users;
    }

    public List<User> findAllStudents() {
        return getUsersByRole("student");
    }

    public void deleteUser(int id) {
        String sql = "DELETE FROM users WHERE id = ?";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace(); 
        }
    }

    public User getUserById(int id) {
        String sql = "SELECT id, username, email, role, avatar, firstName, lastName, gender, createdAt " +
                     "FROM users WHERE id = ?";
        try (Connection c = DatabaseConnect.dbConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = new User();
                    u.setId(rs.getInt("id"));
                    u.setUsername(rs.getString("username"));
                    u.setEmail(rs.getString("email"));
                    u.setRole(rs.getString("role"));
                    u.setAvatar(rs.getString("avatar"));
                    u.setFirstName(rs.getString("firstName"));
                    u.setLastName(rs.getString("lastName"));
                    u.setGender(rs.getString("gender"));
                    long createdAtMillis = rs.getLong("createdAt");
                    if (!rs.wasNull()) {
                        u.setCreatedAt(createdAtMillis);
                    } else {
                        u.setCreatedAt(null);
                    }
                    return u;
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return null;
    }

    public boolean updateProfile(User u) {
        String sql = "UPDATE users SET username=?, firstName=?, lastName=?, gender=?, avatar=? WHERE id=?";
        try (Connection c = DatabaseConnect.dbConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, u.getUsername());
            ps.setString(2, u.getFirstName());
            ps.setString(3, u.getLastName());
            ps.setString(4, u.getGender());
            ps.setString(5, u.getAvatar());
            ps.setInt(6, u.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return false;
    }

    public boolean updatePassword(int userId, String newPwdPlain) {
        String sql = "UPDATE users SET password=? WHERE id=?";
        try (Connection c = DatabaseConnect.dbConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, newPwdPlain);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return false;
    }

    public User findByEmail(String email) {
        String sql = "SELECT * FROM users WHERE email = ?";
        try (Connection c = DatabaseConnect.dbConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToUser(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return null;
    }

    public boolean existsByUsername(String username) {
        if (username == null || username.trim().isEmpty()) return false;
        return findByUsername(username) != null;
    }

    public boolean existsByEmail(String email) {
        if (email == null || email.trim().isEmpty()) return false;
        return findByEmail(email) != null;
    }

    public User createUser(User u) {
        String sql = "INSERT INTO users (username, password, role, email, firstName, lastName, avatar, gender, createdAt) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection c = DatabaseConnect.dbConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, u.getUsername());
            ps.setString(2, u.getPassword());
            ps.setString(3, u.getRole() == null ? "student" : u.getRole()); 
            ps.setString(4, u.getEmail());
            ps.setString(5, u.getFirstName());
            ps.setString(6, u.getLastName());
            ps.setString(7, u.getAvatar());
            ps.setString(8, u.getGender());
            if (u.getCreatedAt() != null) {
                ps.setLong(9, u.getCreatedAt());
            } else {
                ps.setLong(9, System.currentTimeMillis()); 
            }

            int affected = ps.executeUpdate();
            if (affected > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        u.setId(keys.getInt(1)); 
                        return u;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return null; 
    }

    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setUsername(rs.getString("username"));
        user.setPassword(rs.getString("password"));
        user.setRole(rs.getString("role"));
        user.setEmail(rs.getString("email"));
        user.setFirstName(rs.getString("firstName"));
        user.setLastName(rs.getString("lastName"));
        user.setAvatar(rs.getString("avatar"));
        user.setGender(rs.getString("gender"));
      
        long createdAtMillis = rs.getLong("createdAt");
        if (!rs.wasNull()) {
            user.setCreatedAt(createdAtMillis);
        } else {
            user.setCreatedAt(null);
        }
        return user;
    }

    public User authenticate(String username, String password) throws SQLException {
        User user = null;
        String sql = "SELECT * FROM users WHERE username = ?";

        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    if (password.equals(rs.getString("password"))) {
                         user = mapResultSetToUser(rs);
                         if(user != null) user.setPassword(null);
                    }
                }
            }
        } catch (SQLException e) {
            System.err.println("Database error during authentication: " + e.getMessage());
            throw e;
        }
        return user;
    }

    public int getEnrollmentCountByUserId(int userId) {
        String sql = "SELECT COUNT(*) as count FROM enrollments WHERE userId = ?";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    
    public int countAllUsers() {
        String sql = "SELECT COUNT(*) FROM users";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<User> searchUsers(String role) {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE 1=1 ";
        if (role != null && !role.isEmpty()) {
            sql += "AND role = ? ";
        }
        sql += "ORDER BY id DESC";

        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            if (role != null && !role.isEmpty()) {
                ps.setString(1, role);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    users.add(mapResultSetToUser(rs)); 
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }
    
   
}