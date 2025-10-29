package com.poly.assignment; 

import java.io.IOException;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.poly.assignment.beans.SignUpBeans; // Import the bean
import com.poly.assignment.entities.User;       // Import User entity
import com.poly.assignment.services.UserServices; // Import User service

@WebServlet("/signup")
public class SignUpController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserServices userServices = new UserServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/signUpPage.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        SignUpBeans signupBean = new SignUpBeans();
        signupBean.setFirstName(request.getParameter("firstName"));
        signupBean.setLastName(request.getParameter("lastName"));
        String rawUsername = request.getParameter("username");
        signupBean.setUsername(rawUsername != null ? rawUsername.toLowerCase().replaceAll("\\s+", "") : "");
        signupBean.setEmail(request.getParameter("email"));
        signupBean.setPassword(request.getParameter("password"));
        signupBean.setConfirmPassword(request.getParameter("confirmPassword"));

        Map<String, String> errors = signupBean.getErrors();

        boolean validationPassed = errors.isEmpty();
        if (validationPassed) {
            try {
                if (userServices.existsByUsername(signupBean.getUsername())) {
                    errors.put("username", "Tên đăng nhập đã được sử dụng.");
                    validationPassed = false;
                }
                if (userServices.existsByEmail(signupBean.getEmail())) {
                    errors.put("email", "Email đã được sử dụng.");
                    validationPassed = false;
                }
            } catch (Exception e) {
                System.err.println("Error checking user existence: " + e.getMessage());
                e.printStackTrace();
                request.setAttribute("generalError", "Lỗi kiểm tra dữ liệu. Vui lòng thử lại.");
                validationPassed = false; 
            }
        }

        if (validationPassed) {
            User newUser = new User();
            newUser.setUsername(signupBean.getUsername());
            newUser.setPassword(signupBean.getPassword());
            newUser.setEmail(signupBean.getEmail());
            newUser.setFirstName(signupBean.getFirstName());
            newUser.setLastName(signupBean.getLastName());
            newUser.setRole("student"); 
            newUser.setCreatedAt(System.currentTimeMillis()); 

            User createdUser = null;
            try {
                 createdUser = userServices.createUser(newUser);
            } catch (Exception e) {
                 System.err.println("Error creating user: " + e.getMessage());
                 e.printStackTrace();
                 request.setAttribute("generalError", "Đã xảy ra lỗi khi tạo tài khoản. Vui lòng thử lại.");
            }

            if (createdUser != null) {
                response.sendRedirect(request.getContextPath() + "/signin?signupSuccess=true");
                return; 
            }

        }

        request.setAttribute("signupBean", signupBean); 
        request.setAttribute("errors", errors);      

        request.getRequestDispatcher("/signUpPage.jsp").forward(request, response);
    }
}