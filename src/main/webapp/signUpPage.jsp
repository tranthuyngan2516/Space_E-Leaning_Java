<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="${pageContext.request.contextPath}/assets/css/signUpPage.css" rel="stylesheet">
    <style>
        .text-danger { font-size: 0.875em; } /* Style cho thẻ small */
    </style>
</head>
<body>

    <div class="login-page">
        <div class="auth-card shadow-xl">
            <div class="row g-0">
                <div class="col-12 col-lg-6 left-pane">
                    <div class="left-inner">
                        <h1 class="headline">Tạo tài khoản mới 🌱</h1>
                        <p class="subtext">
                            Bắt đầu hành trình học tập với các khoá học chất lượng và cộng
                            đồng sôi động.
                        </p>
                        <ul class="highlights">
                            <li><i class="bi bi-check2-circle"></i> Truy cập khoá đã mua</li>
                            <li><i class="bi bi-check2-circle"></i> Đồng bộ tiến độ</li>
                            <li><i class="bi bi-check2-circle"></i> Ưu đãi định kỳ</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-lg-6 right-pane">
                    <div class="form-panel">
                        <h4 class="mb-1 fw-bold text-center">Đăng ký tài khoản</h4>
                        <p class="text-muted text-center mb-4">Chỉ mất một phút thôi!</p>

                        <c:if test="${not empty requestScope.generalError}">
                             <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                 ${requestScope.generalError}
                                 <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                             </div>
                         </c:if>

                        <form action="${pageContext.request.contextPath}/signup" method="post" novalidate>
                            <div class="form-group mb-3">
                                <label class="form-label fw-medium">
                                    <i class="bi bi-person-lines-fill me-1"></i>Họ và tên
                                </label>
                                <div class="row g-2">
                                    <div class="col-12 col-sm-6">
                                        <input type="text" name="lastName" class="form-control form-control-lg ${not empty errors.lastName ? 'is-invalid' : ''}"
                                               placeholder="Họ" required value="${not empty signupBean.lastName ? signupBean.lastName : ''}" />
                                        <c:if test="${not empty errors.lastName}">
                                            <small class="text-danger">${errors.lastName}</small>
                                        </c:if>
                                    </div>
                                    <div class="col-12 col-sm-6">
                                        <input type="text" name="firstName" class="form-control form-control-lg ${not empty errors.firstName ? 'is-invalid' : ''}"
                                               placeholder="Tên" required value="${not empty signupBean.firstName ? signupBean.firstName : ''}" />
                                        <c:if test="${not empty errors.firstName}">
                                            <small class="text-danger">${errors.firstName}</small>
                                        </c:if>
                                    </div>
                                </div>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label fw-medium">
                                    <i class="bi bi-person-badge me-1"></i>Tên đăng nhập
                                </label>
                                <input type="text" name="username" class="form-control form-control-lg ${not empty errors.username ? 'is-invalid' : ''}"
                                       placeholder="ví dụ: nguyenvana01" required value="${not empty signupBean.username ? signupBean.username : ''}" autocomplete="username" />
                                <c:if test="${not empty errors.username}">
                                    <small class="text-danger">${errors.username}</small>
                                </c:if>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label fw-medium">
                                    <i class="bi bi-envelope me-1"></i>Email
                                </label>
                                <input type="email" name="email" class="form-control form-control-lg ${not empty errors.email ? 'is-invalid' : ''}"
                                       placeholder="nva@example.com" required value="${not empty signupBean.email ? signupBean.email : ''}" autocomplete="email" />
                                <c:if test="${not empty errors.email}">
                                    <small class="text-danger">${errors.email}</small>
                                </c:if>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label fw-medium">
                                    <i class="bi bi-key me-1"></i>Mật khẩu
                                </label>
                                <div class="position-relative">
                                    <input type="password" id="password" name="password" class="form-control form-control-lg ${not empty errors.password ? 'is-invalid' : ''}"
                                           placeholder="≥ 6 ký tự" required autocomplete="new-password" />
                                    <span class="password-toggle-icon" data-target="password">
                                        <i class="bi bi-eye"></i>
                                    </span>
                                </div>
                                <c:if test="${not empty errors.password}">
                                    <small class="text-danger">${errors.password}</small>
                                </c:if>
                            </div>

                            <div class="form-group mb-2">
                                <label class="form-label fw-medium">
                                    <i class="bi bi-key-fill me-1"></i>Xác nhận mật khẩu
                                </label>
                                <div class="position-relative">
                                    <input type="password" id="confirmPassword" name="confirmPassword" class="form-control form-control-lg ${not empty errors.confirmPassword ? 'is-invalid' : ''}"
                                           placeholder="Nhập lại mật khẩu" required autocomplete="new-password" />
                                    <span class="password-toggle-icon" data-target="confirmPassword">
                                        <i class="bi bi-eye"></i>
                                    </span>
                                </div>
                                <c:if test="${not empty errors.confirmPassword}">
                                     <small class="text-danger">${errors.confirmPassword}</small>
                                </c:if>
                            </div>

                            <button type="submit" class="btn btn-login btn-lg w-100 mb-3 fw-bold">
                                Đăng ký
                            </button>

                            <div class="login-links text-center mb-3">
                                <a href="${pageContext.request.contextPath}/signin">Đã có tài khoản? Đăng nhập</a>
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
            document.querySelectorAll('.password-toggle-icon').forEach(toggle => {
                toggle.addEventListener('click', function() {
                    const targetId = this.getAttribute('data-target');
                    const passwordInput = document.getElementById(targetId);
                    const icon = this.querySelector('i');
                    if (passwordInput && icon) {
                        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                        passwordInput.setAttribute('type', type);
                        icon.classList.toggle('bi-eye');
                        icon.classList.toggle('bi-eye-slash');
                    }
                });
            });

            
        });
    </script>
</body>
</html>