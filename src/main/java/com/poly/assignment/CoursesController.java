package com.poly.assignment;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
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
        
        String search = request.getParameter("search");
        String type = request.getParameter("type");
        String mode = request.getParameter("mode");
        String language = request.getParameter("language");
        String sortBy = request.getParameter("sortBy");

        List<Course> courses = new ArrayList<>();
        Map<String, List<Course>> groupedCourses = new TreeMap<>(); 
        String error = null;
        boolean isAdmin = false;

        try {
            courses = courseServices.searchCourses(search, type, mode, language, sortBy);

            for (Course c : courses) {
                String cat = c.getCategory();
                if (cat == null || cat.trim().isEmpty()) {
                    cat = guessCategory(c.getTitle());
                }
                
                if (!groupedCourses.containsKey(cat)) {
                    groupedCourses.put(cat, new ArrayList<>());
                }
                groupedCourses.get(cat).add(c);
            }

            HttpSession session = request.getSession(false);
            if (session != null) {
                User loggedInUser = (User) session.getAttribute("currentUser");
                if (loggedInUser != null && "admin".equalsIgnoreCase(loggedInUser.getRole())) {
                    isAdmin = true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            error = "Không thể tải danh sách khóa học.";
        }

        request.setAttribute("groupedCourses", groupedCourses);
        request.setAttribute("totalCourses", courses.size());
        request.setAttribute("isAdmin", isAdmin);
        request.setAttribute("error", error);

        request.setAttribute("pSearch", search);
        request.setAttribute("pType", type);
        request.setAttribute("pMode", mode);
        request.setAttribute("pLang", language);
        request.setAttribute("pSort", sortBy);

        request.getRequestDispatcher("/coursesPage.jsp").forward(request, response);
    }

    private String guessCategory(String title) {
        if (title == null) return "Other";
        String t = title.toLowerCase();
        if (t.contains("java") || t.contains("spring")) return "Java";
        if (t.contains("sql") || t.contains("database")) return "Database";
        if (t.contains("docker") || t.contains("kubernetes") || t.contains("microservice")) return "DevOps";
        if (t.contains("security")) return "Security";
        return "Other";
    }
}