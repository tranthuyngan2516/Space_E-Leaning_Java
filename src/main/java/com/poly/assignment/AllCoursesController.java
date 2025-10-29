package com.poly.assignment;

import java.io.IOException;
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

    List<Course> courses;
    String error = null;
    
    

    try {
      courses = courseServices.getAllCourses();
    } catch (Exception e) {
      e.printStackTrace();
      error = "Could not load courses. Please try again later.";
      courses = java.util.List.of();
    }

    request.setAttribute("courses", courses);
    request.setAttribute("error", error);

    request.setAttribute("pageTitle", "Admin - All Courses");
    request.setAttribute("breadcrumb", "Admin › Courses");

    request.setAttribute("body", "/admin/views/allCourses.jsp");

    request.getRequestDispatcher("/layout/adminLayout.jsp").forward(request, response);
  }

}