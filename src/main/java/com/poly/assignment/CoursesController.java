package com.poly.assignment;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.poly.assignment.entities.Course;
import com.poly.assignment.entities.User; 
import com.poly.assignment.services.CourseServices;

@WebServlet("/courses")
public class CoursesController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final CourseServices courseServices = new CourseServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Course> courses = null;
        String error = null;
        boolean isAdmin = false;

        try {
            courses = courseServices.getAllCourses();
            HttpSession session = request.getSession(false);
            if (session != null) {
                User loggedInUser = (User) session.getAttribute("currentUser");
                if (loggedInUser != null && "admin".equalsIgnoreCase(loggedInUser.getRole())) {
                    isAdmin = true;
                }
            }
        } catch (Exception e) {
            System.err.println("Error fetching courses: " + e.getMessage());
            e.printStackTrace();
            error = "Could not load courses. Please try again later.";
            courses = List.of();
        }

        request.setAttribute("courses", courses);
        request.setAttribute("error", error);
        request.setAttribute("isAdmin", isAdmin);

        request.getRequestDispatcher("/coursesPage.jsp").forward(request, response);
    }
}