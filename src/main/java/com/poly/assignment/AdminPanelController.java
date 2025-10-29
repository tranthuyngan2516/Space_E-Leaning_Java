package com.poly.assignment;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.poly.assignment.entities.Course;
import com.poly.assignment.entities.User;
import com.poly.assignment.services.CourseServices;
import com.poly.assignment.services.UserServices;

@WebServlet("/admin/panel")
public class AdminPanelController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final CourseServices courseServices = new CourseServices();
    private final UserServices userServices = new UserServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Course> courses;
        List<User> users;
        String coursesError = null;
        String usersError = null;

        try {
            courses = courseServices.getAllCourses();
        } catch (Exception e) {
            System.err.println("Error fetching courses for admin panel: " + e.getMessage());
            e.printStackTrace();
            coursesError = "Could not load courses.";
            courses = java.util.List.of();
        }

        try {
            users = userServices.findAll();
        } catch (Exception e) {
            System.err.println("Error fetching users for admin panel: " + e.getMessage());
            e.printStackTrace();
            usersError = "Could not load users.";
            users = java.util.List.of();
        }

        request.setAttribute("courses", courses);
        request.setAttribute("users", users);
        request.setAttribute("coursesError", coursesError);
        request.setAttribute("usersError", usersError);

        request.setAttribute("pageTitle", "Admin - Dashboard");
        request.setAttribute("breadcrumb", "Admin › Dashboard");

        request.setAttribute("body", "/admin/views/adminPanel.jsp");

        request.getRequestDispatcher("/layout/adminLayout.jsp").forward(request, response);
    }
}
