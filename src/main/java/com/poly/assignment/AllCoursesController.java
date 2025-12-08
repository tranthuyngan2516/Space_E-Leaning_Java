package com.poly.assignment;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.poly.assignment.entities.Course;
import com.poly.assignment.services.CourseServices;

@WebServlet("/admin/allcourses")
public class AllCoursesController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final CourseServices courseServices = new CourseServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String search = request.getParameter("search");
        String type = request.getParameter("type");
        String mode = request.getParameter("mode");
        String language = request.getParameter("language");
        String sortBy = request.getParameter("sortBy");

        List<Course> freeCourses = new ArrayList<>();
        List<Course> paidCourses = new ArrayList<>();
        List<Course> discontinuedCourses = new ArrayList<>();
        String error = null;
        int totalResults = 0;

        try {
           
            List<Course> allCourses = courseServices.searchCourses(search, type, null, mode, language);

            for (Course c : allCourses) {
                if ("DISCONTINUED".equalsIgnoreCase(c.getStatus())) {
                    discontinuedCourses.add(c);
                } else if ("FREE".equalsIgnoreCase(c.getType()) || c.getPrice() == 0) {
                    freeCourses.add(c);
                } else {
                    paidCourses.add(c);
                }
            }
            totalResults = allCourses.size();

        } catch (Exception e) {
            e.printStackTrace();
            error = "Không thể tải dữ liệu khóa học.";
        }

        request.setAttribute("freeCourses", freeCourses);
        request.setAttribute("paidCourses", paidCourses);
        request.setAttribute("discontinuedCourses", discontinuedCourses);
        request.setAttribute("totalResults", totalResults);
        request.setAttribute("error", error);

        request.setAttribute("paramSearch", search);
        request.setAttribute("paramType", type);
        request.setAttribute("paramMode", mode);
        request.setAttribute("paramLang", language);
        request.setAttribute("paramSort", sortBy);

        request.setAttribute("pageTitle", "Admin - Quản lý khóa học");
        request.setAttribute("breadcrumb", "Admin › Khóa học");
        request.setAttribute("body", "/admin/views/allCourses.jsp");

        request.getRequestDispatcher("/layout/adminLayout.jsp").forward(request, response);
    }
}