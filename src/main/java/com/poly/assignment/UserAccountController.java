package com.poly.assignment;

import com.poly.assignment.entities.User;
import com.poly.assignment.services.UserServices;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import java.util.UUID;

@WebServlet(urlPatterns = {"/user/account"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
    maxFileSize = 1024 * 1024 * 10,      // 10 MB
    maxRequestSize = 1024 * 1024 * 15    // 15 MB
)
public class UserAccountController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserServices userServices = new UserServices();
    
    private static final String UPLOAD_DIR = "uploads";

    private User requireLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        User me = (session != null) ? (User) session.getAttribute("currentUser") : null;
        if (me == null) {
            req.getSession().setAttribute("redirectAfterLogin", req.getContextPath() + "/user/account");
            resp.sendRedirect(req.getContextPath() + "/signin");
            return null;
        }
        return me;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User me = requireLogin(req, resp);
        if (me == null) return;

        User fullProfile = userServices.getUserById(me.getId());
        req.setAttribute("profile", fullProfile != null ? fullProfile : me);
        
        req.setAttribute("hideHeaderFooter", true);
        req.setAttribute("body", "/users/views/userAccount.jsp");
        req.getRequestDispatcher("/layout/userLayout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User me = requireLogin(req, resp);
        if (me == null) return;

        String action = req.getParameter("action");
        String successMessage = null;
        String errorMessage = null;

        if ("save".equals(action)) {
            try {
                String username = safe(req.getParameter("username"));
                String firstName = safe(req.getParameter("firstName"));
                String lastName = safe(req.getParameter("lastName"));
                String gender = safe(req.getParameter("gender"));
                String existingAvatar = safe(req.getParameter("existingAvatar"));
                boolean deleteAvatar = "true".equals(req.getParameter("deleteAvatar"));

                if (username.isEmpty() || firstName.isEmpty() || lastName.isEmpty()) {
                    errorMessage = "Vui lòng điền đầy đủ thông tin bắt buộc.";
                } else {
                    String avatarPath = existingAvatar;
                    Part filePart = req.getPart("avatarFile");
                    
                    if (deleteAvatar) {
                        avatarPath = ""; 
                    } else if (filePart != null && filePart.getSize() > 0) {
                        String uploadedPath = saveUploadedFile(req, filePart);
                        if (uploadedPath != null) {
                            avatarPath = uploadedPath;
                        }
                    }

                    User upd = new User();
                    upd.setId(me.getId());
                    upd.setUsername(username);
                    upd.setFirstName(firstName);
                    upd.setLastName(lastName);
                    upd.setGender(gender);
                    upd.setAvatar(avatarPath);

                    if (userServices.updateProfile(upd)) {
                        successMessage = "Cập nhật hồ sơ thành công!";
                        User refreshedUser = userServices.getUserById(me.getId());
                        req.getSession().setAttribute("currentUser", refreshedUser);
                    } else {
                        errorMessage = "Lỗi hệ thống: Không thể lưu thông tin.";
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                errorMessage = "Lỗi xử lý: " + e.getMessage();
            }

        } else if ("changePassword".equals(action)) {
            String newPwd = safe(req.getParameter("newPwd"));
            if (newPwd.length() < 6) {
                errorMessage = "Mật khẩu mới quá ngắn (tối thiểu 6 ký tự).";
            } else {
                if (userServices.updatePassword(me.getId(), newPwd)) {
                    successMessage = "Đổi mật khẩu thành công!";
                } else {
                    errorMessage = "Không thể đổi mật khẩu. Vui lòng thử lại.";
                }
            }
        }

        User currentProfile = userServices.getUserById(me.getId());
        req.setAttribute("profile", currentProfile);
        req.setAttribute("successMessage", successMessage);
        req.setAttribute("errorMessage", errorMessage);
        req.setAttribute("hideHeaderFooter", true);
        req.setAttribute("body", "/users/views/userAccount.jsp");
        req.getRequestDispatcher("/layout/userLayout.jsp").forward(req, resp);
    }

    private String saveUploadedFile(HttpServletRequest req, Part filePart) throws IOException {
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        if (fileName == null || fileName.isEmpty()) return null;

        String extension = "";
        int i = fileName.lastIndexOf('.');
        if (i > 0) extension = fileName.substring(i);

        String uniqueFileName = UUID.randomUUID().toString() + extension;

        String uploadPath = req.getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        try {
            filePart.write(uploadPath + File.separator + uniqueFileName);
            return "/" + UPLOAD_DIR + "/" + uniqueFileName;
        } catch (Exception e) {
            System.err.println("File upload failed: " + e.getMessage());
            return null;
        }
    }

    private String safe(String s) {
        return (s == null) ? "" : s.trim();
    }
}