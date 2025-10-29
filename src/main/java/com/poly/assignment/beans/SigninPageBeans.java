package com.poly.assignment.beans;

import java.util.HashMap;
import java.util.Map;

import lombok.*;
@NoArgsConstructor
@AllArgsConstructor
@Data
public class SigninPageBeans {
	private String username;
	private String password;

	public Map<String, String> getErrors() {
		Map<String, String> errors = new HashMap<>();

		if (username == null || username.trim().isEmpty()) {
			errors.put("username", "Vui lòng nhập tên đăng nhập!");
		}

		if (password == null || password.trim().isEmpty()) {
			errors.put("password", "Vui lòng nhập mật khẩu!");
		}
		return errors;
	}
}
