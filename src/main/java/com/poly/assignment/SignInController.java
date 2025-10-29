package com.poly.assignment; 

import java.io.IOException;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie; 
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession; 
import com.poly.assignment.beans.SigninPageBeans;
import com.poly.assignment.entities.User;
import com.poly.assignment.services.UserServices;
@WebServlet("/signin")
public class SignInController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserServices userServices = new UserServices();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String redirect = request.getParameter("redirect");
        if (redirect != null && !redirect.trim().isEmpty()) {
            request.setAttribute("redirect", redirect);
        }
        request.getRequestDispatcher("/signInPage.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String redirect = request.getParameter("redirect");

        SigninPageBeans signinBean = new SigninPageBeans();
        signinBean.setUsername(request.getParameter("username"));
        signinBean.setPassword(request.getParameter("password"));

        Map<String, String> errors = signinBean.getErrors();
        String generalError = null;
        User authenticatedUser = null;

        if (errors.isEmpty()) {
            try {
                authenticatedUser = userServices.authenticate(signinBean.getUsername(), signinBean.getPassword());
                if (authenticatedUser == null) {
                    generalError = "Tên đăng nhập hoặc mật khẩu không đúng!";
                }
            } catch (Exception e) {
                System.err.println("Login error: " + e.getMessage());
                e.printStackTrace();
                generalError = "Đã xảy ra lỗi trong quá trình đăng nhập. Vui lòng thử lại.";
            }
        }

        if (authenticatedUser != null) {
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", authenticatedUser);

            int expiryTime = 60 * 60 * 24;

            String ctx = request.getContextPath(); 

            Cookie userIdCookie = new Cookie("userId", String.valueOf(authenticatedUser.getId()));
            userIdCookie.setPath(ctx);             
            userIdCookie.setMaxAge(expiryTime);
            userIdCookie.setHttpOnly(true);
            userIdCookie.setSecure(request.isSecure());

            Cookie roleCookie = new Cookie("role", authenticatedUser.getRole());
            roleCookie.setPath(ctx);             
            roleCookie.setMaxAge(expiryTime);
            roleCookie.setHttpOnly(true);
            roleCookie.setSecure(request.isSecure());

            response.addCookie(userIdCookie);
            response.addCookie(roleCookie);

            if (redirect != null && !redirect.trim().isEmpty() && redirect.startsWith("/")) {
                response.sendRedirect(request.getContextPath() + redirect);
            } else {
                String userRole = authenticatedUser.getRole();
                if ("admin".equalsIgnoreCase(userRole)) {
                    response.sendRedirect(request.getContextPath() + "/admin/panel");
                } else if ("student".equalsIgnoreCase(userRole)) {
                    response.sendRedirect(request.getContextPath() + "/home");
                } else {
                    response.sendRedirect(request.getContextPath() + "/signin");
                }
            }
        } else {
            request.setAttribute("signinBean", signinBean);
            request.setAttribute("errors", errors);
            request.setAttribute("generalError", generalError);
            request.setAttribute("redirect", redirect);
            request.getRequestDispatcher("/signInPage.jsp").forward(request, response);
        }
    }
}
