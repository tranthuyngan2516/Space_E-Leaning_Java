package com.poly.assignment; 

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.poly.assignment.entities.Course;
import com.poly.assignment.entities.Enrollment;
import com.poly.assignment.entities.User;
import com.poly.assignment.services.CourseServices;
import com.poly.assignment.services.EnrollmentServices;

@WebServlet("/checkout")
public class CheckoutController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final CourseServices courseService = new CourseServices();
    private final EnrollmentServices enrollmentService = new EnrollmentServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;
        String courseIdStr = request.getParameter("courseId");
        String error = null;
        Course course = null;
        boolean isOwned = false;
        boolean isDiscontinued = false;
        int courseId = -1;

        if (currentUser == null) {
            String queryString = (courseIdStr != null && !courseIdStr.isEmpty()) ? "?courseId=" + courseIdStr : "";
            request.getSession().setAttribute("redirectAfterLogin", request.getContextPath() + "/checkout" + queryString);
            response.sendRedirect(request.getContextPath() + "/signin");
            return;
        }

        if (courseIdStr == null || courseIdStr.trim().isEmpty()) {
            error = "ID khoá học không được cung cấp.";
        } else {
            try {
                courseId = Integer.parseInt(courseIdStr);
                course = courseService.findById(courseId);
                if (course == null) {
                    error = "Không tìm thấy khoá học với ID: " + courseIdStr;
                } else {
                    isDiscontinued = "DISCONTINUED".equalsIgnoreCase(course.getStatus());
                    isOwned = enrollmentService.hasEnrollment(currentUser.getId(), courseId);
                    if (isOwned) {
                        session.setAttribute("infoMessage", "Bạn đã sở hữu khoá học '" + course.getTitle() + "' trước đó.");
                        response.sendRedirect(request.getContextPath() + "/user/courses");
                        return;
                    }
                     if (isDiscontinued) {
                         error = "Khoá học này đã ngừng bán.";
                    }
                }
            } catch (NumberFormatException e) {
                error = "ID khoá học không hợp lệ.";
            } catch (Exception e) {
                error = "Lỗi khi tải thông tin khoá học.";
                e.printStackTrace();
            }
        }

        request.setAttribute("course", course);
        request.setAttribute("error", error);
        request.setAttribute("isDiscontinued", isDiscontinued);
        request.setAttribute("currentUser", currentUser); 

        request.getRequestDispatcher("/checkout/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;
        String courseIdStr = request.getParameter("courseId");
        String gateway = request.getParameter("gateway");
        String error = null;
        Course course = null;
        int courseId = -1;
        boolean paymentSuccess = false; 

        if (currentUser == null) {
            request.getSession().setAttribute("redirectAfterLogin", request.getContextPath() + "/checkout?courseId=" + courseIdStr);
            response.sendRedirect(request.getContextPath() + "/signin");
            return;
        }

        if (courseIdStr == null || courseIdStr.trim().isEmpty()) {
            error = "ID khoá học không hợp lệ.";
        } else {
            try {
                courseId = Integer.parseInt(courseIdStr);
                course = courseService.findById(courseId);
                if (course == null) {
                    error = "Khoá học không tồn tại.";
                } else if ("DISCONTINUED".equalsIgnoreCase(course.getStatus())) {
                    error = "Khoá học này đã ngừng bán.";
                } else {
                    if (enrollmentService.hasEnrollment(currentUser.getId(), courseId)) {
                        session.setAttribute("infoMessage", "Bạn đã sở hữu khoá học '" + course.getTitle() + "' trước đó.");
                        response.sendRedirect(request.getContextPath() + "/user/courses");
                        return; 
                    }
                }
            } catch (NumberFormatException e) {
                error = "ID khoá học không hợp lệ.";
            } catch (Exception e) {
                error = "Lỗi khi kiểm tra khoá học hoặc đăng ký.";
                e.printStackTrace();
            }
        }

        if (error == null && course != null) {
            Enrollment newEnrollment = new Enrollment();
            newEnrollment.setUserId(currentUser.getId());
            newEnrollment.setCourseId(courseId);
            newEnrollment.setAmountPaid("FREE".equalsIgnoreCase(course.getType()) ? 0 : course.getPrice());
            newEnrollment.setCreatedAt(System.currentTimeMillis());
            newEnrollment.setPurchasedAt(System.currentTimeMillis()); 
            newEnrollment.setGateway(gateway);
            newEnrollment.setStatus("PAID"); 

            try {
                boolean success = enrollmentService.addEnrollment(newEnrollment);
                if (success) {
                    paymentSuccess = true; 
                    
                } else {
                    error = "Không thể hoàn tất đăng ký khoá học. Vui lòng thử lại.";
                }
            } catch (Exception e) {
                 error = "Lỗi khi ghi nhận thanh toán vào cơ sở dữ liệu.";
                 e.printStackTrace();
            }
        }

        request.setAttribute("course", course); 
        request.setAttribute("error", error); 
        request.setAttribute("isDiscontinued", course != null && "DISCONTINUED".equalsIgnoreCase(course.getStatus()));
        request.setAttribute("currentUser", currentUser);
        request.setAttribute("gateway", gateway); 
        request.setAttribute("paymentSuccess", paymentSuccess); 
        if (paymentSuccess && course != null) {
             request.setAttribute("courseTitle", course.getTitle()); 
        }

        request.getRequestDispatcher("/checkout/checkout.jsp").forward(request, response);
    }
}