package com.poly.assignment;

import java.io.IOException;
import java.util.List;

import com.poly.assignment.entities.Course; 
import com.poly.assignment.services.CourseServices; 

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = { "/home"})
public class HomeController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final CourseServices courseServices = new CourseServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Course> courses = null;
        String error = null;
        try {
            courses = courseServices.getAllCourses();
        } catch (Exception e) {
            System.err.println("Error fetching courses: " + e.getMessage());
            e.printStackTrace();
            error = "Không thể tải danh sách khoá học. Vui lòng thử lại sau.";
            courses = List.of();
        }

        request.setAttribute("courses", courses);
        request.setAttribute("error", error);

        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        request.getRequestDispatcher("/homePage.jsp").forward(request, response);
    }
}