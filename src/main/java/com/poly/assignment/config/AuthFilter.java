package com.poly.assignment.config;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebFilter(urlPatterns = { "/admin/*", "/user/*" })
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
        throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        Cookie[] cookies = req.getCookies();
        String userId = null;
        String role = null;

        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("userId".equals(cookie.getName())) {
                    userId = cookie.getValue();
                }
                if ("role".equals(cookie.getName())) {
                    role = cookie.getValue();
                }
            }
        }

        if (userId == null || role == null) {
            resp.sendRedirect(req.getContextPath() + "/signin");
            return;
        }

        String uri = req.getRequestURI();

        if (uri.startsWith(req.getContextPath() + "/admin/") && !role.equals("admin")) {
            resp.sendRedirect(req.getContextPath() + "/signin");
            return;
        }

        if (uri.startsWith(req.getContextPath() + "/user/") && !role.equals("student")) {
            resp.sendRedirect(req.getContextPath() + "/signin");
            return;
        }

        chain.doFilter(request, response);
    }
}
