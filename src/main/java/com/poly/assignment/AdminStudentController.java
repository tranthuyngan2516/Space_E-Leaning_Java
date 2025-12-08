package com.poly.assignment;

import java.io.IOException;
import java.util.List;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.poly.assignment.entities.User;
import com.poly.assignment.entities.Comment;
import com.poly.assignment.entities.Enrollment;
import com.poly.assignment.services.UserServices;
import com.poly.assignment.services.CommentServices;
import com.poly.assignment.services.EnrollmentServices;

@WebServlet("/admin/students")
public class AdminStudentController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserServices userServices = new UserServices();
    private final EnrollmentServices enrollmentService = new EnrollmentServices();
    private final CommentServices commentService = new CommentServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<User> students = null;
        String error = null;
        
        User selectedStudent = null;
        List<Enrollment> enrollments = Collections.emptyList();
        List<Comment> comments = Collections.emptyList();
        String panelError = null;

        try {
            students = userServices.getUsersByRole("student");
            
            Map<Integer, Integer> enrollCounts = new HashMap<>();
            for (User student : students) {
                int count = enrollmentService.getEnrollmentCountByUser(student.getId());
                enrollCounts.put(student.getId(), count);
                student.setEnrollCount(count);
            }

            String selectedIdStr = request.getParameter("userId");
            if (selectedIdStr != null && !selectedIdStr.isEmpty()) {
                try {
                    int userId = Integer.parseInt(selectedIdStr);
                    
                    selectedStudent = userServices.getUserById(userId);
                    
                    if (selectedStudent != null) {
                         enrollments = enrollmentService.getEnrollmentsWithCourseDetails(userId);
                         comments = commentService.getCommentsByUserIdWithCourse(userId);
                         
                         selectedStudent.setEnrollCount(enrollments.size());
                         
                    } else {
                        panelError = "Không tìm thấy học viên với ID: " + userId;
                    }
                } catch (NumberFormatException e) {
                    panelError = "ID học viên không hợp lệ.";
                } catch (Exception e) {
                     e.printStackTrace();
                     panelError = "Lỗi khi tải chi tiết hồ sơ: " + e.getMessage();
                }
            }

        } catch (Exception e) {
            System.err.println("Error fetching students: " + e.getMessage());
            e.printStackTrace();
            error = "Could not load student list.";
            students = List.of();
        }

        request.setAttribute("students", students);
        request.setAttribute("error", error);
        
        request.setAttribute("selectedStudent", selectedStudent);
        request.setAttribute("enrollments", enrollments);
        request.setAttribute("comments", comments);
        request.setAttribute("panelError", panelError);

        request.setAttribute("pageTitle", "Admin - Quản lý học viên");
        request.setAttribute("breadcrumb", "Admin › Học viên");
        request.setAttribute("body", "/admin/views/adminStudent.jsp");

        request.getRequestDispatcher("/layout/adminLayout.jsp").forward(request, response);
    }
}