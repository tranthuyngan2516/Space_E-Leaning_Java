package com.poly.assignment; 

import com.poly.assignment.beans.EditCoursesBeans; 
import com.poly.assignment.entities.Course;
import com.poly.assignment.services.CourseServices;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.Map;

@WebServlet("/admin/edit")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 15
)
public class EditCoursesController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final CourseServices courseService = new CourseServices();
   
    private static final String UPLOAD_DIRECTORY = "images";
    private static final String ALL_COURSES_URL = "/admin/allcourses";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        boolean isEdit = false;
        Course course = null;

        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                course = courseService.findById(id);
                if (course != null) {
                    isEdit = true;
                } else {
                    request.setAttribute("errorMessage", "Không tìm thấy khoá học ID: " + id);
                    course = new Course();
                    setDefaultCourseValues(course);
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "ID khoá học không hợp lệ.");
                course = new Course();
                setDefaultCourseValues(course);
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Lỗi khi tải khoá học.");
                course = new Course();
                setDefaultCourseValues(course);
                e.printStackTrace();
            }
        } else {
            course = new Course();
            setDefaultCourseValues(course);
        }

        request.setAttribute("course", course);
        request.setAttribute("isEditMode", isEdit);
        forwardForm(request, response);
    }

    private void setDefaultCourseValues(Course course) {
        course.setType("PAID");
        course.setMode("self-paced");
        course.setLanguage("vi");
        course.setStatus("AVAILABLE");
        course.setPrice(0);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String action = request.getParameter("action");
        boolean isEdit = idStr != null && !idStr.isBlank();

        if ("delete".equals(action) && isEdit) {
            handleDelete(request, response, idStr);
            return;
        }

        handleSave(request, response, isEdit, idStr);
    }

    private void handleDelete(HttpServletRequest request, HttpServletResponse response, String idStr)
            throws ServletException, IOException {
        String msg;
        boolean ok = false;
        int id = -1;
        try {
            id = Integer.parseInt(idStr);
            
            Course course = courseService.findById(id);
            if (course != null && "DISCONTINUED".equals(course.getStatus())) {
                ok = courseService.deleteCourse(id);
                msg = ok ? "Xoá khoá học thành công!" : "Xoá khoá học thất bại (có thể do ràng buộc dữ liệu).";
            } else {
                msg = "Chỉ có thể xoá khoá học đã ngừng bán.";
            }
        } catch (NumberFormatException e) {
            msg = "ID khoá học không hợp lệ.";
        } catch (Exception e) {
            msg = "Lỗi khi xoá khoá học: " + e.getMessage();
            e.printStackTrace();
        }

        if (ok) {
            request.setAttribute("successMessage", msg);
            response.sendRedirect(request.getContextPath() + ALL_COURSES_URL + "?success=true");
        } else {
            request.setAttribute("formError", msg);
            Course course = (id > 0) ? courseService.findById(id) : new Course();
            request.setAttribute("course", course != null ? course : new Course());
            request.setAttribute("isEditMode", course != null);
            forwardForm(request, response);
        }
    }

    private void handleSave(HttpServletRequest request, HttpServletResponse response, boolean isEdit, String idStr)
            throws ServletException, IOException {

        EditCoursesBeans formBean = new EditCoursesBeans();
        populateBeanFromRequest(request, formBean);

        Map<String, String> errors = formBean.getErrors(isEdit);

        Course courseForForm = createCourseEntityFromBean(formBean);
        String existingImage = request.getParameter("existingImage");

        if (isEdit) {
            try { 
                courseForForm.setId(Integer.parseInt(idStr)); 
            } catch (Exception ignored) {}
            
            if (formBean.getImage() == null) {
                boolean deleteImage = "true".equals(request.getParameter("deleteImage"));
                if (!deleteImage && existingImage != null) {
                    courseForForm.setImage(existingImage);
                } else {
                    courseForForm.setImage(null);
                }
            }
        }

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.setAttribute("course", courseForForm);
            request.setAttribute("isEditMode", isEdit);
            forwardForm(request, response);
            return;
        }

        try {
            Course courseToSave = buildCourseEntityAndHandleImage(request, formBean, existingImage);
            boolean ok;
            String okMsg;

            if (isEdit) {
                courseToSave.setId(Integer.parseInt(idStr));
                courseToSave.setUpdatedAt(System.currentTimeMillis());
                ok = courseService.updateCourse(courseToSave);
                okMsg = "Cập nhật khoá học thành công!";
            } else {
                courseToSave.setCreatedAt(System.currentTimeMillis());
                courseToSave.setUpdatedAt(courseToSave.getCreatedAt());
                ok = courseService.insertCourse(courseToSave);
                okMsg = "Thêm khoá học mới thành công!";
            }

            if (ok) {
                request.setAttribute("successMessage", okMsg);
                request.setAttribute("course", courseToSave);
                request.setAttribute("isEditMode", isEdit);
                
                if (!isEdit) {
                    Course emptyCourse = new Course();
                    setDefaultCourseValues(emptyCourse);
                    request.setAttribute("course", emptyCourse);
                }
                
                forwardForm(request, response);
            } else {
                request.setAttribute("formError", "Lưu khoá học thất bại (Lỗi CSDL).");
                request.setAttribute("course", courseToSave);
                request.setAttribute("isEditMode", isEdit);
                forwardForm(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("formError", "ID khoá học không hợp lệ.");
            request.setAttribute("course", courseForForm);
            request.setAttribute("isEditMode", isEdit);
            forwardForm(request, response);
        } catch (Exception e) {
            request.setAttribute("formError", "Đã xảy ra lỗi khi xử lý: " + e.getMessage());
            request.setAttribute("course", courseForForm);
            request.setAttribute("isEditMode", isEdit);
            e.printStackTrace();
            forwardForm(request, response);
        }
    }

    private void populateBeanFromRequest(HttpServletRequest request, EditCoursesBeans bean) throws IOException, ServletException {
        bean.setTitle(request.getParameter("title"));
        bean.setDescription(request.getParameter("description"));
        
        String type = request.getParameter("type");
        bean.setType(type);
        
        if ("FREE".equalsIgnoreCase(type)) {
            bean.setPrice("0");
        } else {
            bean.setPrice(request.getParameter("price"));
        }
        
        bean.setMode(request.getParameter("mode"));
        bean.setLanguage(request.getParameter("language"));
        bean.setCategory(request.getParameter("category"));
        bean.setStatus(request.getParameter("status"));

        Part imagePart = request.getPart("image");
        if (imagePart != null && imagePart.getSize() > 0 && imagePart.getSubmittedFileName() != null && !imagePart.getSubmittedFileName().isBlank()) {
            bean.setImage(imagePart);
        } else {
            bean.setImage(null);
        }
    }

    private Course createCourseEntityFromBean(EditCoursesBeans bean) {
        Course course = new Course();
        course.setTitle(bean.getTitle());
        course.setDescription(bean.getDescription());
        
        if ("FREE".equalsIgnoreCase(bean.getType())) {
            course.setPrice(0);
        } else {
            try {
                course.setPrice(Integer.parseInt(bean.getPrice().replaceAll("[^0-9]", "")));
            } catch (Exception e) {
                course.setPrice(0);
            }
        }
        
        course.setType(bean.getType());
        course.setMode(bean.getMode());
        course.setLanguage(bean.getLanguage());
        course.setCategory(bean.getCategory());
        course.setStatus(bean.getStatus());
        return course;
    }

    private Course buildCourseEntityAndHandleImage(HttpServletRequest request, EditCoursesBeans formBean, String existingImage)
            throws IOException, ServletException {

        Course course = createCourseEntityFromBean(formBean);

        String imagePathResult = existingImage;
        boolean deleteImage = "true".equals(request.getParameter("deleteImage"));
        Part filePart = formBean.getImage();

        String uploadRootPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;
        File uploadDir = new File(uploadRootPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        if (deleteImage || (filePart != null && filePart.getSize() > 0)) {
            if (existingImage != null && !existingImage.isBlank()) {
                try {
                    String oldFileName = Paths.get(existingImage).getFileName().toString();
                    Files.deleteIfExists(Paths.get(uploadRootPath + File.separator + oldFileName));
                    String srcDirPath = getServletContext().getRealPath("/" + UPLOAD_DIRECTORY);
                    if (srcDirPath != null) {
                        Files.deleteIfExists(Paths.get(srcDirPath, oldFileName));
                    }
                } catch (IOException e) {
                    System.err.println("Warning: Could not delete old image: " + existingImage + " - " + e.getMessage());
                }
            }
            imagePathResult = "";
        }

        if (filePart != null && filePart.getSize() > 0) {
            String originalFileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String extension = "";
            int lastDot = originalFileName.lastIndexOf('.');
            extension = (lastDot > 0) ? originalFileName.substring(lastDot) : ".tmp";
            String uniqueFileName = System.currentTimeMillis() + "_" + Math.abs(originalFileName.hashCode()) + extension;
            uniqueFileName = uniqueFileName.replaceAll("[^a-zA-Z0-9._-]", "_");

            Path filePath = Paths.get(uploadRootPath + File.separator + uniqueFileName);

            try (InputStream fileContent = filePart.getInputStream()) {
                Files.copy(fileContent, filePath, StandardCopyOption.REPLACE_EXISTING);
                imagePathResult = "/" + UPLOAD_DIRECTORY + "/" + uniqueFileName;

                try {
                    String srcDirPath = getServletContext().getRealPath("/" + UPLOAD_DIRECTORY);
                    if (srcDirPath != null) {
                        Path srcDestPath = Paths.get(srcDirPath, uniqueFileName);
                        Files.copy(filePath, srcDestPath, StandardCopyOption.REPLACE_EXISTING);
                    }
                } catch (IOException copyEx) {
                    System.err.println("Warning: Could not copy image to src/main/webapp/images: " + copyEx.getMessage());
                }

            } catch (IOException e) {
                System.err.println("Error saving uploaded file: " + e.getMessage());
                e.printStackTrace();
                throw new IOException("Could not save uploaded image file.", e);
            }
        }

        course.setImage(imagePathResult);
        return course;
    }
    

    private void forwardForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("body", "/admin/views/editCourses.jsp");
        request.getRequestDispatcher("/layout/adminLayout.jsp").forward(request, response);
    }
}