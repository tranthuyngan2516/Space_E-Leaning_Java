package com.poly.assignment.services;

import com.poly.assignment.config.DatabaseConnect;
import com.poly.assignment.entities.Comment;
import com.poly.assignment.entities.User; // Ensure User entity is imported

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CommentServices {

    private Comment mapResultSetToBaseComment(ResultSet rs) throws SQLException {
        Comment comment = new Comment();
        comment.setId(rs.getInt("id"));
        comment.setCourseId(rs.getInt("courseId"));
        comment.setUserId(rs.getInt("userId"));
        comment.setText(rs.getString("text"));
        comment.setParentId(rs.getInt("parentId"));
        if (rs.wasNull()) {
            comment.setParentId(null);
        }
        comment.setLikes(rs.getInt("likes")); 
        long createdAtMillis = rs.getLong("createdAt");
        if (!rs.wasNull()) {
            comment.setCreatedAt(createdAtMillis);
        } else {
            comment.setCreatedAt(null);
        }
        return comment;
    }

    /**
     * Gets comments for a course, joining user data and populating the User object within Comment.
     * Orders by creation date descending.
     * @param courseId The ID of the course.
     * @return List of Comments with associated User data.
     * @throws SQLException If a database error occurs.
     */
    public List<Comment> getCommentsByCourseIdWithUser(int courseId) throws SQLException {
        List<Comment> comments = new ArrayList<>();
        String sql = "SELECT c.*, u.username, u.firstName, u.lastName, u.avatar, u.role " +
                     "FROM comments c LEFT JOIN users u ON c.userId = u.id " +
                     "WHERE c.courseId = ? ORDER BY c.createdAt DESC";

        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, courseId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Comment comment = mapResultSetToBaseComment(rs);

                    User user = new User();
                    user.setId(comment.getUserId()); 
                    user.setUsername(rs.getString("username"));
                    user.setFirstName(rs.getString("firstName"));
                    user.setLastName(rs.getString("lastName"));
                    user.setAvatar(rs.getString("avatar"));
                    user.setRole(rs.getString("role"));
                    comment.setUser(user);

                    comments.add(comment);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error getting comments with user for course ID " + courseId + ": " + e.getMessage());
            e.printStackTrace();
            throw e; 
        }
        return comments;
    }

    /**
     * Gets comments by a user, joining basic user and course data.
     * Orders by creation date descending. Renamed from findByUserId.
     * @param userId The ID of the user.
     * @return List of Comments with associated User and basic Course info.
     * @throws SQLException If a database error occurs.
     */
    public List<Comment> getCommentsByUserIdWithCourse(int userId) throws SQLException {
        List<Comment> list = new ArrayList<>();
        String sql = "SELECT c.*, u.username, u.firstName, u.lastName, u.avatar, u.role, cr.title AS courseTitle, cr.image AS courseImage " +
                     "FROM comments c " +
                     "JOIN users u ON u.id = c.userId " +
                     "LEFT JOIN courses cr ON cr.id = c.courseId " +
                     "WHERE c.userId = ? " +
                     "ORDER BY c.createdAt DESC";

        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Comment comment = mapResultSetToBaseComment(rs);

                    User user = new User();
                    user.setUsername(rs.getString("username"));
                    user.setFirstName(rs.getString("firstName"));
                    user.setLastName(rs.getString("lastName"));
                    user.setAvatar(rs.getString("avatar"));
                    user.setRole(rs.getString("role"));
                    comment.setUser(user);

                    comment.setCourseTitle(rs.getString("courseTitle"));
                    comment.setCourseImage(rs.getString("courseImage"));

                    list.add(comment);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error getting comments by user ID " + userId + ": " + e.getMessage());
            e.printStackTrace();
            throw e; 
        }
        return list;
    }

    /**
     * Adds a new comment or reply, returning the created object with ID.
     * @param comment The Comment object (must have userId, courseId, text; parentId optional).
     * @return The created Comment object with its generated ID, or null if failed.
     * @throws SQLException If a database error occurs during insertion.
     */
    public Comment addComment(Comment comment) throws SQLException {
        String sql = "INSERT INTO comments (courseId, userId, text, parentId, likes, createdAt) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, comment.getCourseId());
            ps.setInt(2, comment.getUserId());
            ps.setString(3, comment.getText());

            if (comment.getParentId() != null) {
                ps.setInt(4, comment.getParentId());
            } else {
                ps.setNull(4, Types.INTEGER);
            }
            ps.setInt(5, Math.max(0, comment.getLikes())); 

            Long createdAtTimestamp = comment.getCreatedAt();
            if (createdAtTimestamp != null && createdAtTimestamp > 0) {
                ps.setLong(6, createdAtTimestamp);
            } else {
                long now = System.currentTimeMillis();
                ps.setLong(6, now);
                comment.setCreatedAt(now); 
            }

            int affectedRows = ps.executeUpdate();

            if (affectedRows > 0) {
                try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        comment.setId(generatedKeys.getInt(1)); 
                        return comment; 
                    } else {
                        throw new SQLException("Creating comment failed, no ID obtained.");
                    }
                }
            } else {
                 return null; 
            }
        } catch (SQLException e) {
            System.err.println("Error adding comment: " + e.getMessage());
            e.printStackTrace();
            throw e; 
        }
    }

    /**
     * Deletes a comment by its ID (intended for Admin use).
     * Does NOT automatically delete replies.
     * @param commentId The ID of the comment to delete.
     * @return true if successful, false otherwise.
     */
    public boolean deleteComment(int commentId) {
        String sql = "DELETE FROM comments WHERE id = ?";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, commentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error deleting comment ID " + commentId + ": " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Increments the like count for a comment.
     * @param commentId The ID of the comment to like.
     * @return true if successful, false otherwise.
     */
    public boolean incrementLikes(int commentId) {
        String sql = "UPDATE comments SET likes = COALESCE(likes, 0) + 1 WHERE id = ?";
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, commentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error incrementing likes for comment ID " + commentId + ": " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

   
}