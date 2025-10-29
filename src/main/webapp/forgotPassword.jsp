<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!doctype html>
<html lang="vi">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Forgot Password</title>

    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet"
      crossorigin="anonymous"
    />
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet"
    />
  </head>

  <body class="bg-light d-flex justify-content-center align-items-center vh-100">
    <div class="card shadow p-4" style="max-width: 400px; width: 100%">
      <div class="text-center mb-4">
        <img
          src="${pageContext.request.contextPath}/images/Purple_Planet_Logo.svg"
          alt="Space E-Learning Logo"
          style="max-width: 100px"
        />
        <h1 class="h5 fw-bold mt-3">Khôi phục mật khẩu</h1>
      </div>

      <form id="forgotForm" action="${pageContext.request.contextPath}/forgotPassword" method="post">
        <div class="mb-3 input-group">
          <span class="input-group-text">
            <i class="bi bi-envelope-at"></i>
          </span>
          <input
            type="email"
            class="form-control"
            id="email"
            name="email"
            placeholder="Nhập email của bạn"
            required
          />
        </div>
        <button type="submit" class="btn btn-success w-100">
          <i class="bi bi-send"></i>
          Gửi yêu cầu khôi phục
        </button>
      </form>

      <div id="messageBox" class="alert mt-3 d-none" role="alert"></div>

      <div class="text-center mt-4 small">
        <a href="${pageContext.request.contextPath}/signInPage.jsp" class="me-2 text-success">
          <i class="bi bi-box-arrow-in-right me-2"></i>Đăng nhập
        </a> |
        <a href="${pageContext.request.contextPath}/homePage.jsp" class="ms-2 text-success">
          <i class="bi bi-house-fill me-2"></i>Trang chủ
        </a>
      </div>
    </div>

    <script
      src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
      crossorigin=""
    ></script>

  </body>
</html>
