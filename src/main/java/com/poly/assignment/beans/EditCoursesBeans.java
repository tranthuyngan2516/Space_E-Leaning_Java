package com.poly.assignment.beans;

import java.util.HashMap;
import java.util.Map;
import javax.servlet.http.Part;
import lombok.*;

@NoArgsConstructor
@AllArgsConstructor
@Data
public class EditCoursesBeans {
    private String title = "";
    private String description = "";
    private String price = "";
    private String type = "PAID";
    private String mode = "self-paced";
    private String language = "vi";
    private String category = "";
    private String status = "AVAILABLE";
    private Part image;

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private static boolean isValidPrice(String s) {
        if (isBlank(s)) return false;
        try {
            int p = Integer.parseInt(s.replaceAll("[.,đ\\s₫]", ""));
            return p >= 0;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    public Map<String, String> getErrors(boolean isEditMode) {
        Map<String, String> errors = new HashMap<>();

        // Basic Field Validations
        if (isBlank(title)) {
            errors.put("title", "Tiêu đề khoá học không được để trống.");
        }
        if (isBlank(description)) {
            errors.put("description", "Mô tả không được để trống.");
        }
        if (isBlank(type)) {
            errors.put("type", "Vui lòng chọn loại khoá học.");
        }
        if (isBlank(mode)) {
            errors.put("mode", "Vui lòng chọn hình thức học.");
        }
        if (isBlank(language)) {
            errors.put("language", "Vui lòng chọn ngôn ngữ.");
        }
        if (isBlank(category)) {
            errors.put("category", "Vui lòng nhập hoặc chọn danh mục.");
        }
        if (isBlank(status)) {
            errors.put("status", "Vui lòng chọn trạng thái.");
        }

        if ("FREE".equalsIgnoreCase(type)) {
            // For FREE courses, price is always 0 - no validation needed
            // The controller will handle setting price to 0
        } else {
            // For PAID courses, validate price
            if (isBlank(price)) {
                errors.put("price", "Vui lòng nhập giá khoá học.");
            } else if (!isValidPrice(price)) {
                errors.put("price", "Giá khoá học không hợp lệ (phải là số >= 0).");
            } else {
                try {
                    int priceValue = Integer.parseInt(price.replaceAll("[^0-9]", ""));
                    if (priceValue < 1000) {
                        errors.put("price", "Giá khoá học trả phí phải từ 1,000đ trở lên.");
                    }
                } catch (NumberFormatException e) {
                }
            }
        }

        // Image Validation
        if (!isEditMode && (image == null || image.getSize() == 0 || isBlank(image.getSubmittedFileName()))) {
            errors.put("image", "Ảnh bìa là bắt buộc khi tạo mới.");
        } else if (image != null && image.getSize() > 0 && !isBlank(image.getSubmittedFileName())) {
            String contentType = image.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                errors.put("image", "File upload phải là hình ảnh hợp lệ (jpeg, png, gif, webp...).");
            }
            long maxSize = 2 * 1024 * 1024;
            if (image.getSize() > maxSize) {
                errors.put("image", "Kích thước ảnh không được vượt quá 2MB.");
            }
        }

        return errors;
    }

    public boolean hasErrors(boolean isEditMode) {
        return !getErrors(isEditMode).isEmpty();
    }
}