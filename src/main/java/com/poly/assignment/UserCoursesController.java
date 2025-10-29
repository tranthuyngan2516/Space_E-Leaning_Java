package com.poly.assignment;

import java.io.IOException;
import java.util.Collections;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.poly.assignment.entities.Enrollment;
import com.poly.assignment.entities.User;
import com.poly.assignment.services.EnrollmentServices;

@WebServlet("/user/courses")
public class UserCoursesController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final EnrollmentServices enrollmentService = new EnrollmentServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null) {
            String redirectUrl = request.getContextPath() + "/signin?redirect=" + 
                               java.net.URLEncoder.encode("/user/courses", "UTF-8");
            response.sendRedirect(redirectUrl);
            return;
        }

        List<Enrollment> enrollments = Collections.emptyList();
        String error = null;
        boolean loading = false;
        int totalEnrollments = 0;

        try {
            loading = true;
            request.setAttribute("loading", loading);
            
            enrollments = enrollmentService.getEnrollmentsWithCourseDetails(currentUser.getId());
            totalEnrollments = enrollments != null ? enrollments.size() : 0;
            
        } catch (Exception e) {
            System.err.println("Error fetching user enrollments for user ID " + currentUser.getId() + ": " + e.getMessage());
            e.printStackTrace();
            error = "Không tải được danh sách khoá học.";
        } finally {
            loading = false;
            request.setAttribute("loading", loading);
        }

        request.setAttribute("enrollments", enrollments != null ? enrollments : Collections.emptyList());
        request.setAttribute("error", error);
        request.setAttribute("totalEnrollments", totalEnrollments);

        try {
            request.setAttribute("body", "/users/views/userCourses.jsp");
            request.getRequestDispatcher("/layout/userLayout.jsp").forward(request, response);
        } catch (Exception e) {
            System.err.println("Error forwarding to JSP: " + e.getMessage());
            e.printStackTrace();
        }
    }
}