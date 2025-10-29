<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liên hệ</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="${pageContext.request.contextPath}/assets/css/contactPage.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/header.css" />
    
    <style>
        .captcha-input { max-width: 150px; }
    </style>
</head>
<body>

     <jsp:include page="/layout/header.jsp" /> 

    <div class="contact-page">
        <header class="hero">
            <div class="container text-center">
                <h1 class="hero-title">
                  <i class="bi bi-envelope me-2"></i>Liên hệ với chúng tôi
                </h1>
                <p class="hero-sub">
                  Nếu bạn cần hỗ trợ, phản hồi hay hợp tác – hãy để lại lời nhắn.
                </p>
            </div>
        </header>

        <main class="container py-4">
            <div class="row g-4 justify-content-center">
                <div class="col-lg-7">
                    <div class="card border-0 shadow-sm rounded-4">
                        <div class="card-body p-4">
                             <h5 class="fw-bold mb-3"><i class="bi bi-chat-right-text me-2"></i>Gửi yêu cầu</h5>
                             <%-- Form points to the ContactController servlet --%>
                             <form id="contactForm" action="${pageContext.request.contextPath}/contact" method="post" novalidate>
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="fullname" class="form-label small fw-semibold">Họ và tên</label>
                                        <input id="fullname" name="fullname" type="text" class="form-control" placeholder="Nguyễn Văn A" required
                                               value="${not empty requestScope.fullname ? requestScope.fullname : ''}" />
                                        <small class="text-muted">Nhập tên để tiện liên hệ bạn.</small>
                                    </div>

                                    <div class="col-md-6">
                                        <label for="email" class="form-label small fw-semibold">Email</label>
                                        <input id="email" name="email" type="email" class="form-control" placeholder="nguyenvana@gmail.com" required
                                               value="${not empty requestScope.email ? requestScope.email : ''}" />
                                        <small class="text-muted">Chúng tôi sẽ phản hồi qua email này.</small>
                                    </div>

                                    <div class="col-md-6">
                                         <label for="phoneNumber" class="form-label small fw-semibold">Số điện thoại (không bắt buộc)</label>
                                         <input id="phoneNumber" name="phoneNumber" type="tel" class="form-control" placeholder="09xx xxx xxx" pattern="^[0-9\\s+()-]{8,}$"
                                                value="${not empty requestScope.phoneNumber ? requestScope.phoneNumber : ''}" />
                                         <small class="text-muted">Có thể để trống.</small>
                                     </div>

                                    <div class="col-md-6">
                                        <label for="subject" class="form-label small fw-semibold">Tiêu đề</label>
                                        <input id="subject" name="subject" class="form-control" placeholder="Chủ đề liên hệ" required
                                               value="${not empty requestScope.subject ? requestScope.subject : ''}" />
                                    </div>

                                    <div class="col-12">
                                        <label for="message" class="form-label small fw-semibold">Nội dung</label>
                                        <textarea id="message" name="message" class="form-control" rows="5" placeholder="Mô tả ngắn gọn vấn đề hoặc yêu cầu của bạn…" required>${not empty requestScope.message ? requestScope.message : ''}</textarea>
                                        <small class="text-muted">Càng chi tiết, đội ngũ càng hỗ trợ nhanh.</small>
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label small fw-semibold">Mã xác minh</label>
                                        <div class="d-flex align-items-center gap-2 flex-wrap">
                                            <%-- Display captcha from session --%>
                                            <div class="captcha-box">${sessionScope.captchaText_contact}</div>
                                            <a href="${pageContext.request.contextPath}/contact" class="btn btn-outline-secondary btn-sm" title="Tạo mã mới">
                                                <i class="bi bi-arrow-clockwise"></i>
                                            </a>
                                            <input type="text" name="captchaInput" class="form-control captcha-input" placeholder="Nhập mã" required />
                                        </div>
                                        <c:if test="${not empty requestScope.captchaError}">
                                            <small class="text-danger d-block mt-1">
                                                <i class="bi bi-exclamation-circle me-1"></i>${requestScope.captchaError}
                                            </small>
                                        </c:if>
                                        <c:if test="${empty requestScope.captchaError}">
                                             <small class="text-muted d-block mt-1">Phân biệt chữ HOA/thường.</small>
                                        </c:if>
                                    </div>

                                    <div class="col-12">
                                        <button type="submit" class="btn btn-success w-100 fw-semibold">
                                            <i class="bi bi-send-check me-1"></i> Gửi yêu cầu hỗ trợ
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="col-lg-5">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                         <div class="card-body p-4">
                            <h5 class="fw-bold mb-3"><i class="bi bi-geo-alt me-2"></i>Thông tin liên hệ</h5>
                            <ul class="list-unstyled small mb-4 text-muted">
                                <li class="mb-2"><i class="bi bi-envelope me-2 text-success"></i>support@space-elearning.vn</li>
                                <li class="mb-2"><i class="bi bi-telephone me-2 text-success"></i>+84 90 000 0000</li>
                                <li class="mb-2"><i class="bi bi-clock me-2 text-success"></i>08:30–17:30 (T2–T6)</li>
                            </ul>
                            <div class="mini-map">
                                <div class="mini-map-bg"></div>
                                <div class="mini-map-mask"></div>
                                <div class="mini-map-pin"><i class="bi bi-geo-alt-fill"></i></div>
                            </div>
                            <small class="text-muted d-block mt-2">Văn phòng FPoly Cần Thơ – hỗ trợ online toàn quốc.</small>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>

 <jsp:include page="/layout/footer.jsp" /> 

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const urlParams = new URLSearchParams(window.location.search);
            const success = urlParams.get('success');

            if (success === 'true') {
                Swal.fire({
                    title: 'Yêu cầu đã được gửi!',
                    text: 'Chúng tôi sẽ phản hồi bạn sớm nhất có thể.',
                    icon: 'success',
                    timer: 3000,
                    timerProgressBar: true,
                    showConfirmButton: false
                });

                if (window.history.replaceState) {
                    const cleanUrl = window.location.protocol + "//" + window.location.host + window.location.pathname;
                    window.history.replaceState({path: cleanUrl}, '', cleanUrl);
                }
            }

            const form = document.getElementById('contactForm');
            if(form) {
                 form.addEventListener('submit', event => {
                    if (!form.checkValidity()) {
                      event.preventDefault();
                      event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                 }, false);
            }
        });
    </script>

</body>
</html>