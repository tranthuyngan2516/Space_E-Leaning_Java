package com.poly.assignment.services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement; // Needed for RETURN_GENERATED_KEYS
import java.sql.Types;    // Needed for setting NULL for Long
import java.util.ArrayList;
import java.util.List;

import com.poly.assignment.config.DatabaseConnect; // Ensure correct import
import com.poly.assignment.entities.Course;       // Ensure correct import

public class CourseServices {

    private Course mapResultSetToCourse(ResultSet rs) throws SQLException {
        Course course = new Course();
        course.setId(rs.getInt("id"));
        course.setTitle(rs.getString("title"));
        course.setDescription(rs.getString("description"));
        course.setPrice(rs.getInt("price")); 
        course.setType(rs.getString("type"));
        course.setMode(rs.getString("mode"));
        course.setLanguage(rs.getString("language"));
        course.setImage(rs.getString("image"));
        course.setCategory(rs.getString("category")); 
        course.setStatus(rs.getString("status"));    

        long createdAtMillis = rs.getLong("createdAt");
        if (!rs.wasNull()) {
            course.setCreatedAt(createdAtMillis);
        } else {
            course.setCreatedAt(null);
        }

        long updatedAtMillis = rs.getLong("updatedAt");
        if (!rs.wasNull()) {
            course.setUpdatedAt(updatedAtMillis);
        } else {
            course.setUpdatedAt(null);
        }
        return course;
    }

    public List<Course> getAllCourses() throws SQLException { // Declare SQLException
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT id, title, description, price, type, mode, language, image, category, status, createdAt, updatedAt FROM courses";
        try (Connection connection = DatabaseConnect.dbConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                courses.add(mapResultSetToCourse(resultSet));
            }
        } catch (SQLException e) {
            System.err.println("Error getting all courses: " + e.getMessage());
            e.printStackTrace();
            throw e; 
        } catch (Exception e) {
             System.err.println("Unexpected error getting all courses: " + e.getMessage());
             e.printStackTrace();
        }
        return courses;
    }

    public Course findById(int id) {
        String sql = "SELECT id, title, description, price, type, mode, language, image, category, status, createdAt, updatedAt " +
                     "FROM courses WHERE id = ?";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToCourse(rs);
                }
            }
        } catch (Exception e) {
            System.err.println("Error finding course by ID " + id + ": " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public boolean insertCourse(Course course) {
        String sql = "INSERT INTO courses (title, description, price, type, mode, language, image, category, status, createdAt, updatedAt) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection connection = DatabaseConnect.dbConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, course.getTitle());
            statement.setString(2, course.getDescription());
            statement.setInt(3, course.getPrice()); 
            statement.setString(4, course.getType());
            statement.setString(5, course.getMode());
            statement.setString(6, course.getLanguage());
            statement.setString(7, course.getImage());
            statement.setString(8, course.getCategory()); 
            statement.setString(9, course.getStatus());  

            if (course.getCreatedAt() != null) {
                statement.setLong(10, course.getCreatedAt());
            } else {
                statement.setNull(10, Types.BIGINT);
            }
            if (course.getUpdatedAt() != null) {
                statement.setLong(11, course.getUpdatedAt());
            } else {
                 statement.setNull(11, Types.BIGINT);
            }

            return statement.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error inserting course: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public Course insertCourseAndGetId(Course course) {
        String sql = "INSERT INTO courses (title, description, price, type, mode, language, image, category, status, createdAt, updatedAt) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection connection = DatabaseConnect.dbConnection();
             PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            statement.setString(1, course.getTitle());
            statement.setString(2, course.getDescription());
            statement.setInt(3, course.getPrice());
            statement.setString(4, course.getType());
            statement.setString(5, course.getMode());
            statement.setString(6, course.getLanguage());
            statement.setString(7, course.getImage());
            statement.setString(8, course.getCategory());
            statement.setString(9, course.getStatus());

            if (course.getCreatedAt() != null) statement.setLong(10, course.getCreatedAt());
            else statement.setNull(10, Types.BIGINT);
            if (course.getUpdatedAt() != null) statement.setLong(11, course.getUpdatedAt());
            else statement.setNull(11, Types.BIGINT);

            int affectedRows = statement.executeUpdate();

            if (affectedRows > 0) {
                try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        course.setId(generatedKeys.getInt(1)); 
                        return course;
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("Error inserting course and getting ID: " + e.getMessage());
            e.printStackTrace();
        }
        return null; 
    }


    public boolean updateCourse(Course course) {
        String sql = "UPDATE courses SET title=?, description=?, price=?, type=?, mode=?, language=?, image=?, category=?, status=?, updatedAt=? WHERE id=?";
        try (Connection connection = DatabaseConnect.dbConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, course.getTitle());
            statement.setString(2, course.getDescription());
            statement.setInt(3, course.getPrice());
            statement.setString(4, course.getType());
            statement.setString(5, course.getMode());
            statement.setString(6, course.getLanguage());
            statement.setString(7, course.getImage());
            statement.setString(8, course.getCategory()); 
            statement.setString(9, course.getStatus());  

            if (course.getUpdatedAt() != null) {
                statement.setLong(10, course.getUpdatedAt());
            } else {
                 statement.setNull(10, Types.BIGINT);
            }

            statement.setInt(11, course.getId()); 

            return statement.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error updating course ID " + course.getId() + ": " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteCourse(int id) {
        String sql = "DELETE FROM courses WHERE id=?";
        try (Connection connection = DatabaseConnect.dbConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error deleting course ID " + id + ": " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}