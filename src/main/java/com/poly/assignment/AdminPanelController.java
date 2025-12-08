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

        String currentTab = request.getParameter("tab");
        if (currentTab == null || currentTab.isEmpty()) {
            currentTab = "courses";
        }

        String fType = request.getParameter("fType");
        String fStatus = request.getParameter("fStatus");
        String fSearch = request.getParameter("fSearch");

        String fRole = request.getParameter("fRole");

        int totalCoursesCount = courseServices.countAllCourses();
        int paidCoursesCount = courseServices.countPaidCourses();
        int totalUsersCount = userServices.countAllUsers();
        
        double paidRate = 0;
        if (totalCoursesCount > 0) {
            paidRate = (paidCoursesCount * 100.0) / totalCoursesCount;
        }

        List<Course> filteredCourses = courseServices.searchCourses(fSearch, fType, fStatus, null, null);
        List<User> filteredUsers = userServices.searchUsers(fRole);

        request.setAttribute("courses", filteredCourses);
        request.setAttribute("users", filteredUsers);
        
        request.setAttribute("totalCoursesCount", totalCoursesCount);
        request.setAttribute("totalUsersCount", totalUsersCount);
        request.setAttribute("paidRate", paidRate);

        request.setAttribute("currentTab", currentTab);
        request.setAttribute("fType", fType);
        request.setAttribute("fStatus", fStatus);
        request.setAttribute("fSearch", fSearch);
        request.setAttribute("fRole", fRole);

        request.setAttribute("pageTitle", "Admin - Dashboard");
        request.setAttribute("body", "/admin/views/adminPanel.jsp");

        request.getRequestDispatcher("/layout/adminLayout.jsp").forward(request, response);
    }
}