package com.poly.assignment;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession; // Import HttpSession
import java.io.IOException;

@WebServlet("/logout")
public class LogoutController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String[] NAMES = { "userId", "role", "username", "JSESSIONID" };

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String ctx = request.getContextPath();                 
        String ctxSlash = ctx.endsWith("/") ? ctx : ctx + "/"; 
        String root = "/";

        for (String name : NAMES) {
            expire(response, request, name, ctx);
            expire(response, request, name, ctxSlash);
            expire(response, request, name, root);
        }

        HttpSession s = request.getSession(false);
        if (s != null) s.invalidate();

        response.sendRedirect(request.getContextPath() + "/signin");
    }

    private static void expire(HttpServletResponse resp, HttpServletRequest req, String name, String path) {
        Cookie c = new Cookie(name, "");
        c.setMaxAge(0);                     
        c.setPath(path);                     
        c.setHttpOnly(true);
        c.setSecure(req.isSecure());
        resp.addCookie(c);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doPost(req, resp);
    }
}
