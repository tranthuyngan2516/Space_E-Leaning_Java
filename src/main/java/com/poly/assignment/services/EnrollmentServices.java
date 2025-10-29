package com.poly.assignment.services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.poly.assignment.config.DatabaseConnect;
import com.poly.assignment.entities.Enrollment;
import com.poly.assignment.entities.Course;

public class EnrollmentServices {
    
	public List<Enrollment> getEnrollmentsWithCourseDetails(int userId) throws SQLException {
	    List<Enrollment> enrollments = new ArrayList<>();
	    
	    String sql = "SELECT e.id as enrollId, e.userId, e.courseId, e.amountPaid, e.createdAt, " +
	                "e.gateway, e.purchasedAt, e.status as enrollStatus, " +
	                "c.title, c.description, c.price, c.type, c.mode, c.language, " +
	                "c.image, c.category, c.status as courseStatus, c.createdAt as courseCreatedAt, " +
	                "c.updatedAt as courseUpdatedAt " +
	                "FROM enrollments e " +
	                "LEFT JOIN courses c ON e.courseId = c.id " +
	                "WHERE e.userId = ? " +
	                "ORDER BY COALESCE(e.purchasedAt, e.createdAt) DESC";
	    
	    try (Connection conn = DatabaseConnect.dbConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	        
	        ps.setInt(1, userId);
	        
	        try (ResultSet rs = ps.executeQuery()) {
	            while (rs.next()) {
	                Enrollment enrollment = new Enrollment();
	                enrollment.setId(rs.getInt("enrollId"));
	                enrollment.setUserId(rs.getInt("userId"));
	                enrollment.setCourseId(rs.getInt("courseId"));
	                
	                int amountPaid = rs.getInt("amountPaid");
	                enrollment.setAmountPaid(rs.wasNull() ? null : amountPaid);
	                
	                long createdAt = rs.getLong("createdAt");
	                enrollment.setCreatedAt(rs.wasNull() ? null : createdAt);
	                
	                enrollment.setGateway(rs.getString("gateway"));
	                
	                long purchasedAt = rs.getLong("purchasedAt");
	                enrollment.setPurchasedAt(rs.wasNull() ? null : purchasedAt);
	                
	                enrollment.setStatus(rs.getString("enrollStatus"));
	                
	                Course course = new Course();
	                course.setId(rs.getInt("courseId"));
	                course.setTitle(rs.getString("title"));
	                course.setDescription(rs.getString("description"));
	                course.setPrice(rs.getInt("price"));
	                course.setType(rs.getString("type"));
	                course.setMode(rs.getString("mode"));
	                course.setLanguage(rs.getString("language"));
	                course.setImage(rs.getString("image"));
	                course.setCategory(rs.getString("category"));
	                course.setStatus(rs.getString("courseStatus"));
	                
	                long courseCreatedAt = rs.getLong("courseCreatedAt");
	                if (!rs.wasNull()) {
	                    course.setCreatedAt(courseCreatedAt);
	                } else {
	                    course.setCreatedAt(null);
	                }
	                
	                long courseUpdatedAt = rs.getLong("courseUpdatedAt");
	                if (!rs.wasNull()) {
	                    course.setUpdatedAt(courseUpdatedAt);
	                } else {
	                    course.setUpdatedAt(null);
	                }
	                
	                enrollment.setCourse(course);
	                enrollments.add(enrollment);
	            }
	        }
	    } catch (SQLException e) {
	        System.err.println("Error getting enrollments with course details for user " + userId + ": " + e.getMessage());
	        throw e;
	    }
	    
	    return enrollments;
	}

    public int getEnrollmentCountByUser(int userId) throws SQLException {
        String sql = "SELECT COUNT(*) as total FROM enrollments WHERE userId = ?";
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("total");
                }
            }
        } catch (SQLException e) {
            System.err.println("Error getting enrollment count for user " + userId + ": " + e.getMessage());
            throw e;
        }
        
        return 0;
    }
    
    public boolean hasEnrollment(int userId, int courseId) {
        String sql = "SELECT COUNT(*) FROM enrollments WHERE userId = ? AND courseId = ?";
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            ps.setInt(2, courseId);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (Exception e) {
            System.err.println("Error checking enrollment: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean addEnrollment(Enrollment enrollment) {
        String sql = "INSERT INTO enrollments (userId, courseId, purchasedAt, createdAt, amountPaid, gateway, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, enrollment.getUserId());
            ps.setInt(2, enrollment.getCourseId());
            
            if (enrollment.getPurchasedAt() != null) {
                ps.setLong(3, enrollment.getPurchasedAt());
            } else {
                ps.setNull(3, java.sql.Types.BIGINT);
            }
            
            if (enrollment.getCreatedAt() != null) {
                ps.setLong(4, enrollment.getCreatedAt());
            } else {
                ps.setNull(4, java.sql.Types.BIGINT);
            }
            
            if (enrollment.getAmountPaid() != null) {
                ps.setInt(5, enrollment.getAmountPaid());
            } else {
                ps.setNull(5, java.sql.Types.INTEGER);
            }
            
            ps.setString(6, enrollment.getGateway());
            ps.setString(7, enrollment.getStatus());
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("Error adding enrollment: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Đếm số lượng khóa học đang hoạt động mà user đã đăng ký
     */
    public int getActiveEnrollmentCountByUser(int userId) throws SQLException {
        String sql = "SELECT COUNT(*) as active_enrollments " +
                     "FROM enrollments e " +
                     "JOIN courses c ON e.courseId = c.id " +
                     "WHERE e.userId = ? AND c.status != 'DISCONTINUED'";
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("active_enrollments");
                }
            }
        } catch (SQLException e) {
            System.err.println("Error counting active enrollments for user ID " + userId + ": " + e.getMessage());
            throw e;
        }
        return 0;
    }

    /**
     * Kiểm tra user có khóa học nào không
     */
    public boolean hasAnyEnrollment(int userId) {
        try {
            return getEnrollmentCountByUser(userId) > 0;
        } catch (SQLException e) {
            System.err.println("Error checking if user has any enrollment: " + e.getMessage());
            return false;
        }
    }
    
    /**
     * Lấy tất cả enrollments với sắp xếp theo ngày
     */
    public List<Enrollment> getAllEnrollmentsSortedByDate(String sortOrder) throws SQLException {
        List<Enrollment> enrollments = new ArrayList<>();
        
        String order = "DESC";
        if ("asc".equalsIgnoreCase(sortOrder)) {
            order = "ASC";
        }
        
        String sql = "SELECT e.*, " +
                     "c.id as course_id, c.title, c.description, c.price, c.type, c.mode, " +
                     "c.language, c.image, c.category, c.status, c.createdAt as course_created, c.updatedAt " +
                     "FROM enrollments e " +
                     "LEFT JOIN courses c ON e.courseId = c.id " +
                     "ORDER BY COALESCE(e.purchasedAt, e.createdAt) " + order;
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Enrollment enrollment = mapResultSetToEnrollment(rs);
                enrollments.add(enrollment);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching all enrollments sorted by date: " + e.getMessage());
            throw e;
        }
        
        return enrollments;
    }

    /**
     * Lấy enrollments theo khoảng thời gian
     */
    public List<Enrollment> getEnrollmentsByDateRange(Long startDate, Long endDate, String sortOrder) throws SQLException {
        List<Enrollment> enrollments = new ArrayList<>();
        
        String order = "DESC";
        if ("asc".equalsIgnoreCase(sortOrder)) {
            order = "ASC";
        }
        
        StringBuilder sql = new StringBuilder(
            "SELECT e.*, " +
            "c.id as course_id, c.title, c.description, c.price, c.type, c.mode, " +
            "c.language, c.image, c.category, c.status, c.createdAt as course_created, c.updatedAt " +
            "FROM enrollments e " +
            "LEFT JOIN courses c ON e.courseId = c.id " +
            "WHERE 1=1"
        );
        
        List<Object> params = new ArrayList<>();
        
        if (startDate != null) {
            sql.append(" AND COALESCE(e.purchasedAt, e.createdAt) >= ?");
            params.add(startDate);
        }
        
        if (endDate != null) {
            sql.append(" AND COALESCE(e.purchasedAt, e.createdAt) <= ?");
            params.add(endDate);
        }
        
        sql.append(" ORDER BY COALESCE(e.purchasedAt, e.createdAt) ").append(order);
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Enrollment enrollment = mapResultSetToEnrollment(rs);
                    enrollments.add(enrollment);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error fetching enrollments by date range: " + e.getMessage());
            throw e;
        }
        
        return enrollments;
    }

    private Enrollment mapResultSetToEnrollment(ResultSet rs) throws SQLException {
        Enrollment enrollment = new Enrollment();
        enrollment.setId(rs.getInt("id"));
        enrollment.setUserId(rs.getInt("userId"));
        enrollment.setCourseId(rs.getInt("courseId"));
        
        long purchasedAt = rs.getLong("purchasedAt");
        enrollment.setPurchasedAt(rs.wasNull() ? null : purchasedAt);
        
        long createdAt = rs.getLong("createdAt");
        enrollment.setCreatedAt(rs.wasNull() ? null : createdAt);
        
        enrollment.setAmountPaid(rs.getInt("amountPaid"));
        enrollment.setGateway(rs.getString("gateway"));
        enrollment.setStatus(rs.getString("status"));
        
        try {
            Course course = new Course();
            course.setId(rs.getInt("course_id"));
            course.setTitle(rs.getString("title"));
            course.setDescription(rs.getString("description"));
            course.setPrice(rs.getInt("price"));
            course.setType(rs.getString("type"));
            course.setMode(rs.getString("mode"));
            course.setLanguage(rs.getString("language"));
            course.setImage(rs.getString("image"));
            course.setCategory(rs.getString("category"));
            course.setStatus(rs.getString("status"));
            
            long courseCreated = rs.getLong("course_created");
            course.setCreatedAt(rs.wasNull() ? null : courseCreated);
            
            long updatedAt = rs.getLong("updatedAt");
            course.setUpdatedAt(rs.wasNull() ? null : updatedAt);
            
            enrollment.setCourse(course);
        } catch (SQLException e) {
            System.err.println("Course data not available in result set: " + e.getMessage());
        }
        
        return enrollment;
    }

    /**
     * Lấy số lượng enrollments theo ngày (cho biểu đồ)
     */
    public Map<String, Integer> getEnrollmentCountByDay(int days) {
        Map<String, Integer> result = new HashMap<>();
        
        String sql = "SELECT FORMAT(DATEADD(SECOND, COALESCE(purchasedAt, createdAt)/1000, '1970-01-01'), 'yyyy-MM-dd') as enrollment_date, " +
                     "COUNT(*) as count " +
                     "FROM enrollments " +
                     "WHERE COALESCE(purchasedAt, createdAt) >= ? " +
                     "GROUP BY FORMAT(DATEADD(SECOND, COALESCE(purchasedAt, createdAt)/1000, '1970-01-01'), 'yyyy-MM-dd') " +
                     "ORDER BY enrollment_date ASC";
        
        long startTime = System.currentTimeMillis() - (days * 24L * 60 * 60 * 1000);
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setLong(1, startTime);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String date = rs.getString("enrollment_date");
                    int count = rs.getInt("count");
                    result.put(date, count);
                }
            }
        } catch (Exception e) {
            System.err.println("Error fetching enrollment count by day: " + e.getMessage());
            e.printStackTrace();
        }
        
        return result;
    }

    /**
     * Lấy doanh thu theo ngày (cho biểu đồ revenue)
     */
    public Map<String, Double> getRevenueByDay(int days) {
        Map<String, Double> result = new HashMap<>();
        
        String sql = "SELECT FORMAT(DATEADD(SECOND, COALESCE(e.purchasedAt, e.createdAt)/1000, '1970-01-01'), 'yyyy-MM-dd') as revenue_date, " +
                     "SUM(COALESCE(e.amountPaid, c.price)) as daily_revenue " +
                     "FROM enrollments e " +
                     "LEFT JOIN courses c ON e.courseId = c.id " +
                     "WHERE COALESCE(e.purchasedAt, e.createdAt) >= ? " +
                     "AND (e.status = 'PAID' OR e.status = 'COMPLETED' OR e.amountPaid > 0) " +
                     "GROUP BY FORMAT(DATEADD(SECOND, COALESCE(e.purchasedAt, e.createdAt)/1000, '1970-01-01'), 'yyyy-MM-dd') " +
                     "ORDER BY revenue_date ASC";
        
        long startTime = System.currentTimeMillis() - (days * 24L * 60 * 60 * 1000);
        
        try (Connection conn = DatabaseConnect.dbConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setLong(1, startTime);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String date = rs.getString("revenue_date");
                    double revenue = rs.getDouble("daily_revenue");
                    result.put(date, revenue);
                }
            }
        } catch (Exception e) {
            System.err.println("Error fetching revenue by day: " + e.getMessage());
            e.printStackTrace();
        }
        
        return result;
    }
}