package com.poly.assignment;
import java.io.IOException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/contact")
public class ContactController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String CAPTCHA_SESSION_KEY = "captchaText_contact";
    private static final String CHARACTERS = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz23456789";
    private static final int CAPTCHA_LENGTH = 5;

    private String generateCaptchaText() {
        Random random = new Random();
        StringBuilder captcha = new StringBuilder(CAPTCHA_LENGTH);
        for (int i = 0; i < CAPTCHA_LENGTH; i++) {
            captcha.append(CHARACTERS.charAt(random.nextInt(CHARACTERS.length())));
        }
        return captcha.toString();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String captchaText = generateCaptchaText();
        session.setAttribute(CAPTCHA_SESSION_KEY, captchaText);

        request.getRequestDispatcher("/contactPage.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8"); 
        HttpSession session = request.getSession();

        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String phoneNumber = request.getParameter("phoneNumber");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");
        String captchaInput = request.getParameter("captchaInput");

        String expectedCaptcha = (String) session.getAttribute(CAPTCHA_SESSION_KEY);

        String captchaError = null;
        boolean success = false;

        if (captchaInput == null || expectedCaptcha == null || !captchaInput.trim().equals(expectedCaptcha)) {
            captchaError = "Mã xác minh không đúng.";
        } else {
           
            System.out.println("Contact Form Submitted:");
            System.out.println("Full Name: " + fullname);
            System.out.println("Email: " + email);
            System.out.println("Phone: " + phoneNumber);
            System.out.println("Subject: " + subject);
            System.out.println("Message: " + message);

            success = true; 
        }

        String newCaptchaText = generateCaptchaText();
        session.setAttribute(CAPTCHA_SESSION_KEY, newCaptchaText);

        if (success) {
          
            response.sendRedirect(request.getContextPath() + "/contact?success=true");
        } else {
            request.setAttribute("fullname", fullname);
            request.setAttribute("email", email);
            request.setAttribute("phoneNumber", phoneNumber);
            request.setAttribute("subject", subject);
            request.setAttribute("message", message);
            request.setAttribute("captchaError", captchaError);
            request.getRequestDispatcher("/contactPage.jsp").forward(request, response);
        }
    }
}