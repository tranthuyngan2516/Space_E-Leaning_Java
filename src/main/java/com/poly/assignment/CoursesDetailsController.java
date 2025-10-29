package com.poly.assignment;

import com.poly.assignment.entities.Course;
import com.poly.assignment.entities.Comment;
import com.poly.assignment.entities.User;
import com.poly.assignment.services.CourseServices;
import com.poly.assignment.services.CommentServices;
import com.poly.assignment.services.EnrollmentServices;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.*;

@WebServlet(urlPatterns = {"/course-details", "/admin/course-details"})
public class CoursesDetailsController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CourseServices courseSv = new CourseServices();
    private final CommentServices commentSv = new CommentServices();
    private final EnrollmentServices enrollSv = new EnrollmentServices();

    private int parseIntOrZero(String v) {
        try { return Integer.parseInt(v); } catch (Exception e) { return 0; }
    }
    
    private String safeAnchor(String v) {
        if (v == null) return "#commentForm";
        v = v.trim();
        return v.startsWith("#") ? v : "#commentForm";
    }
    
    private String enc(String s) {
        return URLEncoder.encode(s, StandardCharsets.UTF_8);
    }
    
    private boolean isAdmin(User me) {
        return me != null && "admin".equalsIgnoreCase(me.getRole());
    }
    
    private boolean isLoggedIn(User me) {
        return me != null;
    }
    
    private String timeAgo(long timestamp) {
        long diff = Math.max(1, (System.currentTimeMillis() - timestamp) / 1000);
        if (diff < 60) return diff + "s trước";
        long m = diff / 60;
        if (m < 60) return m + " phút trước";
        long h = m / 60;
        if (h < 24) return h + " giờ trước";
        long d = h / 24;
        return d + " ngày trước";
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");

        String action = Optional.ofNullable(req.getParameter("action")).orElse("").trim();
        int courseId = parseIntOrZero(Optional.ofNullable(req.getParameter("courseId")).orElse("0"));
        String anchor = safeAnchor(req.getParameter("anchor"));

        User me = (User) req.getSession().getAttribute("currentUser");
        boolean authed = isLoggedIn(me);
        boolean admin  = isAdmin(me);

        if (!authed) {
            String redirectBack = req.getRequestURI() + "?id=" + courseId + "#commentForm";
            resp.sendRedirect(req.getContextPath() + "/signin?redirect=" + enc(redirectBack));
            return;
        }

        Course course = courseSv.findById(courseId);
        if (course == null) {
            resp.sendRedirect(req.getContextPath() + "/courses");
            return;
        }

        boolean owned = (!admin) && enrollSv.hasEnrollment(me.getId(), courseId);

        try {
            switch (action) {
                case "add": {
                    String text = Optional.ofNullable(req.getParameter("text")).orElse("").trim();
                    if (!text.isEmpty() && (admin || owned)) {
                        Comment c = new Comment();
                        c.setCourseId(courseId);
                        c.setUserId(me.getId());
                        c.setText(text);
                        c.setParentId(null);
                        c.setLikes(0);
                        c.setCreatedAt(System.currentTimeMillis());
                        commentSv.addComment(c);
                    }
                    break;
                }
                case "reply": {
                    String text = Optional.ofNullable(req.getParameter("text")).orElse("").trim();
                    int parentId = parseIntOrZero(req.getParameter("parentId"));
                    if (!text.isEmpty() && parentId > 0 && (admin || owned)) {
                        Comment c = new Comment();
                        c.setCourseId(courseId);
                        c.setUserId(me.getId());
                        c.setText(text);
                        c.setParentId(parentId);
                        c.setLikes(0);
                        c.setCreatedAt(System.currentTimeMillis());
                        commentSv.addComment(c);
                    }
                    break;
                }
                case "like": {
                    int commentId = parseIntOrZero(req.getParameter("commentId"));
                    if (commentId > 0) {
                        commentSv.incrementLikes(commentId);
                    }
                    break;
                }
                case "delete": {
                    if (admin) {
                        int commentId = parseIntOrZero(req.getParameter("commentId"));
                        if (commentId > 0) {
                            commentSv.deleteComment(commentId);
                        }
                    }
                    break;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        String servletPath = req.getServletPath(); 
        String redirectUrl = req.getContextPath();
        if (servletPath.contains("/admin")) {
            redirectUrl += "/admin/course-details"; 
        } else {
            redirectUrl += "/course-details"; 
        }
        resp.sendRedirect(redirectUrl + "?id=" + courseId + anchor);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        int courseId = parseIntOrZero(idStr);

        boolean fromAdminContext = req.getServletPath().contains("/admin");
        
        String error = "";
        Course course = null;

        try {
            if (courseId <= 0) {
                error = "Thiếu hoặc sai ID khoá học.";
            } else {
                course = courseSv.findById(courseId);
                if (course == null) {
                    error = "Khoá học không tồn tại.";
                }
            }
        } catch (Exception e) {
            error = "Không tải được khoá học.";
        }

        User me = (User) req.getSession().getAttribute("currentUser");
        boolean isAuthed = isLoggedIn(me);
        boolean isAdmin = isAdmin(me);
        
        String viewType = "public"; 
        if (isAdmin) {
            viewType = "admin";
        } else if (isAuthed) {
            viewType = "student";
        }

        boolean owned = false;
        if (isAuthed && !isAdmin && course != null) {
            try {
                owned = enrollSv.hasEnrollment(me.getId(), courseId);
            } catch (Exception ignored) {}
        }

        List<Comment> comments = Collections.emptyList();
        String commentsError = "";
        if (course != null) {
            try {
                comments = commentSv.getCommentsByCourseIdWithUser(courseId);
                for (Comment comment : comments) {
                    comment.setTimeAgo(timeAgo(comment.getCreatedAt()));
                }
            } catch (SQLException e) {
                commentsError = "Không tải được bình luận.";
            }
        }

        req.setAttribute("course", course);
        req.setAttribute("error", error);
        req.setAttribute("isAuthed", isAuthed);
        req.setAttribute("isAdmin", isAdmin); 
        req.setAttribute("owned", owned);
        req.setAttribute("me", me);
        req.setAttribute("comments", comments);
        req.setAttribute("commentsError", commentsError);
        req.setAttribute("viewType", viewType); 

        if (isAdmin && fromAdminContext) {
            req.setAttribute("pageTitle", "Admin - Chi tiết khoá học");
            req.setAttribute("breadcrumb", "Admin › Khoá học › Chi tiết");
            req.setAttribute("body", "/detailsCourses/coursesDetails.jsp"); 
            req.getRequestDispatcher("/layout/adminLayout.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/detailsCourses/coursesDetails.jsp").forward(req, resp);
        }
    }
}