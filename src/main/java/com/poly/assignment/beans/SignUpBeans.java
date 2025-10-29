package com.poly.assignment.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.*;

@NoArgsConstructor
@AllArgsConstructor
@Data
public class SignUpBeans {

    private String firstName;
    private String lastName;
    private String username;
    private String email;
    private String password;
    private String confirmPassword;

    private static final String EMAIL_REGEX = "^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$";

    public Map<String, String> getErrors() {
        Map<String, String> errors = new HashMap<>();

        String fn = safeTrim(firstName);
        String ln = safeTrim(lastName);
        String un = safeTrim(username);
        String em = safeTrim(email);
        String pw = password;          
        String cfpw = confirmPassword;

        if (isBlank(ln)) errors.put("lastName", "Vui lòng nhập Họ.");
        if (isBlank(fn)) errors.put("firstName", "Vui lòng nhập Tên.");
        if (isBlank(un)) errors.put("username", "Vui lòng nhập Tên đăng nhập.");
        if (isBlank(em)) errors.put("email", "Vui lòng nhập Email.");
        if (isBlank(pw)) errors.put("password", "Vui lòng nhập Mật khẩu.");
        if (isBlank(cfpw)) errors.put("confirmPassword", "Vui lòng nhập Xác nhận mật khẩu.");

        if (!isBlank(em) && !em.matches(EMAIL_REGEX)) {
            errors.put("email", "Email không hợp lệ.");
        }

        if (!isBlank(pw) && pw.length() < 6) {
            errors.put("password", "Mật khẩu phải có ít nhất 6 ký tự.");
        }

        if (!isBlank(pw) && !isBlank(cfpw) && !pw.equals(cfpw)) {
            errors.put("confirmPassword", "Mật khẩu không khớp!");
        }

        return errors;
    }

    public boolean hasErrors() {
        return !getErrors().isEmpty();
    }
    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private static String safeTrim(String s) {
        return s == null ? null : s.trim();
    }
}
