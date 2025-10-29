package com.poly.assignment;

import com.poly.assignment.entities.User;
import com.poly.assignment.services.UserServices;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.file.*;

@WebServlet(urlPatterns = {"/user/account"})
@MultipartConfig(maxFileSize = 10 * 1024 * 1024)
public class UserAccountController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserServices userServices = new UserServices();
    private static final String UPLOAD_DIR = "images";

    private User requireLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        User me = (session != null) ? (User) session.getAttribute("currentUser") : null;
        if (me == null) {
            String ctx = req.getContextPath();
            req.getSession().setAttribute("redirectAfterLogin", ctx + "/user/account");
            resp.sendRedirect(ctx + "/signin"); 
            return null;
        }
        return me;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        User me = requireLogin(req, resp);
        if (me == null) return;

        User full = userServices.getUserById(me.getId());
        if (full == null) full = me; 

        req.setAttribute("profile", full);
        req.setAttribute("hideHeaderFooter", true); 

        req.getSession().removeAttribute("successMessage");
        req.getSession().removeAttribute("errorMessage");

        req.setAttribute("body", "/users/views/userAccount.jsp");
        req.getRequestDispatcher("/layout/userLayout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        User me = requireLogin(req, resp);
        if (me == null) return;

        String action = safe(req.getParameter("action"));
        String successMessage = null; 
        String errorMessage = null;  

        if ("save".equals(action)) {
            String username  = safe(req.getParameter("username"));
            String firstName = safe(req.getParameter("firstName"));
            String lastName  = safe(req.getParameter("lastName"));
            String gender    = safe(req.getParameter("gender"));
            String existingAvatar = safe(req.getParameter("existingAvatar")); 
            boolean deleteAvatar  = "true".equals(req.getParameter("deleteAvatar")); 

            Part avatarPart = null;
            try { avatarPart = req.getPart("avatarFile"); } catch (Exception ignored) {} 

            String avatarPath = existingAvatar;

            if (deleteAvatar) {
                avatarPath = ""; 
            } else if (avatarPart != null && avatarPart.getSize() > 0) {
                try {
                    avatarPath = saveUploadedFile(avatarPart); 
                } catch (IOException e) {
                    errorMessage = "Lỗi khi lưu ảnh đại diện.";
                    e.printStackTrace();
                }
            }

            // Validate
            if (errorMessage == null && (username.isEmpty() || firstName.isEmpty() || lastName.isEmpty())) {
                errorMessage = "Vui lòng nhập đầy đủ Username, Họ và Tên.";
            }

            if (errorMessage == null) {
                User upd = new User();
                upd.setId(me.getId());
                upd.setUsername(username);
                upd.setFirstName(firstName);
                upd.setLastName(lastName);
                upd.setGender(gender);
                upd.setAvatar(avatarPath);

                boolean ok = userServices.updateProfile(upd);
                if (ok) {
                    successMessage = "Đã lưu hồ sơ thành công!";
                    HttpSession session = req.getSession(false);
                    if (session != null) {
                        User updatedUser = userServices.getUserById(me.getId()); 
                        if (updatedUser != null) {
                            session.setAttribute("currentUser", updatedUser);
                        }
                    }
                } else {
                    errorMessage = "Không thể lưu hồ sơ vào cơ sở dữ liệu.";
                }
            }
        }
        else if ("changePassword".equals(action)) {
            String newPwd = safe(req.getParameter("newPwd"));
            if (newPwd.length() < 6) {
                errorMessage = "Mật khẩu mới phải có ít nhất 6 ký tự.";
            } else {
                boolean ok = userServices.updatePassword(me.getId(), newPwd);
                if (ok) {
                    successMessage = "Đổi mật khẩu thành công!";
                } else {
                    errorMessage = "Đổi mật khẩu thất bại. Vui lòng thử lại.";
                }
            }
        }
        else {
            errorMessage = "Hành động không hợp lệ.";
        }

        User currentProfile = userServices.getUserById(me.getId()); 
        if (currentProfile == null) currentProfile = me;

        req.setAttribute("profile", currentProfile);
        req.setAttribute("hideHeaderFooter", true);
        req.setAttribute("successMessage", successMessage); 
        req.setAttribute("errorMessage", errorMessage);    

        req.setAttribute("body", "/users/views/userAccount.jsp");
        req.getRequestDispatcher("/layout/userLayout.jsp").forward(req, resp);
    }

    private String saveUploadedFile(Part filePart) throws IOException {
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString(); 
        if (fileName.isEmpty()) return null; 

        String extension = "";
        int i = fileName.lastIndexOf('.');
        if (i > 0) {
            extension = fileName.substring(i); 
        }
        String uniqueFileName = System.currentTimeMillis() + "_" + Math.abs(fileName.hashCode()) + extension; 

        String deployDirPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File deployDir = new File(deployDirPath);
        if (!deployDir.exists()) deployDir.mkdirs();
        Path deploySavePath = Paths.get(deployDirPath, uniqueFileName);

        try (InputStream in = filePart.getInputStream()) {
            Files.copy(in, deploySavePath, StandardCopyOption.REPLACE_EXISTING);
        }

        String srcDirPath = "/Users/tranthithuyngan/eclipse-workspace/NganTTTPC09942_assignment/src/main/webapp/images"; 
        try {
            Path srcSavePath = Paths.get(srcDirPath, uniqueFileName);
            Files.copy(deploySavePath, srcSavePath, StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
             System.err.println("Warning: Could not copy avatar to source directory: " + e.getMessage());
        }

        return "/" + UPLOAD_DIR + "/" + uniqueFileName; 
    }


    private String safe(String s) { return (s == null) ? "" : s.trim(); }
}