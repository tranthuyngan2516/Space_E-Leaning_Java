<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="${pageContext.request.contextPath}/assets/css/signInPage.css" rel="stylesheet">
</head>
<body>

    <div class="login-page">
        <div class="auth-card shadow-xl">
            <div class="row g-0">
                <div class="col-12 col-lg-6 left-pane">
                    <div class="left-inner">
                        <h1 class="headline">Chào mừng trở lại ✨</h1>
                        <p class="subtext">
                            Rất vui được gặp lại bạn. Hãy đăng nhập để tiếp tục hành trình học
                            tập và khám phá các khóa học yêu thích.
                        </p>
                        <ul class="highlights">
                            <li><i class="bi bi-check2-circle"></i> Nội dung cập nhật liên tục</li>
                            <li><i class="bi bi-check2-circle"></i> Theo dõi tiến độ học</li>
                            <li><i class="bi bi-check2-circle"></i> Cộng đồng học tập năng động</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-lg-6 right-pane">
                    <div class="form-panel">
                        <h4 class="mb-1 fw-bold text-center">Đăng nhập</h4>
                        <p class="text-muted text-center mb-4">Mừng bạn quay lại!</p>

                        <form action="${pageContext.request.contextPath}/signin" method="post" novalidate>
                            <c:if test="${not empty requestScope.redirect or not empty param.redirect}">
                                <input type="hidden" name="redirect" value="${not empty requestScope.redirect ? requestScope.redirect : param.redirect}" />
                            </c:if>

                            <c:if test="${not empty requestScope.generalError}">
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    ${requestScope.generalError}
                                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                                </div>
                            </c:if>

                            <div class="form-group mb-3">
                                <label for="username" class="form-label fw-medium">
                                    <i class="bi bi-person me-1"></i>Tên đăng nhập
                                </label>
                                <input type="text" id="username" name="username" class="form-control form-control-lg" placeholder="Tên đăng nhập"
                                       value="${not empty signinBean.username ? signinBean.username : ''}" autocomplete="username" required /> 
                                <div class="error-placeholder">
                                    <c:if test="${not empty errors.username}"> 
                                        <small class="text-danger">${errors.username}</small>
                                    </c:if>
                                </div>
                            </div>

                            <div class="form-group mb-3">
                                <label for="password" class="form-label fw-medium">
                                    <i class="bi bi-key me-1"></i>Mật khẩu
                                </label>
                                <div class="position-relative">
                                    <input type="password" id="password" name="password" class="form-control form-control-lg" placeholder="Mật khẩu"
                                           autocomplete="current-password" required /> 
                                    <span class="password-toggle-icon" id="togglePassword">
                                        <i class="bi bi-eye" id="togglePasswordIcon"></i>
                                    </span>
                                </div>
                                <div class="error-placeholder">
                                     <c:if test="${not empty errors.password}"> 
                                        <small class="text-danger">${errors.password}</small>
                                    </c:if>
                                </div>
                            </div>

                            <button type="submit" class="btn btn-login btn-lg w-100 mb-3 fw-bold">
                                Đăng nhập
                            </button>

                            <div class="login-links text-center mb-4">
                                <a href="${pageContext.request.contextPath}/forgot">Quên mật khẩu</a>
                                <span class="mx-2 text-muted">|</span>
                                <a href="${pageContext.request.contextPath}/signup">Đăng ký</a>
                            </div>

                            <div class="text-center">
                                <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary btn-sm">
                                    <i class="bi bi-arrow-left me-1"></i>Về trang chủ
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <div class="blob blob-1"></div>
            <div class="blob blob-2"></div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const togglePassword = document.getElementById('togglePassword');
            const passwordInput = document.getElementById('password');
            const toggleIcon = document.getElementById('togglePasswordIcon');

            if (togglePassword && passwordInput && toggleIcon) {
                togglePassword.addEventListener('click', function (e) {
                    const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                    passwordInput.setAttribute('type', type);
                    if (type === 'password') {
                        toggleIcon.classList.remove('bi-eye-slash');
                        toggleIcon.classList.add('bi-eye');
                    } else {
                        toggleIcon.classList.remove('bi-eye');
                        toggleIcon.classList.add('bi-eye-slash');
                    }
                });
            }
        });
    </script>
</body>
</html>