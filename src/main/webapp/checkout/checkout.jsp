<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="${pageContext.request.contextPath}/assets/css/checkoutPage.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    <style>
        .checkout-hidden { display: none !important; }
    </style>
</head>
<body>

    <c:set var="ctx" value="${pageContext.request.contextPath}" />
    <c:set var="course" value="${requestScope.course}" />
    <c:set var="error" value="${requestScope.error}" />
    <c:set var="isDiscontinued" value="${requestScope.isDiscontinued}" />
    <c:set var="currentUser" value="${requestScope.currentUser}" />
    <c:set var="selectedGateway" value="${not empty requestScope.gateway ? requestScope.gateway : 'VNPAY'}" />
    <c:set var="paymentSuccess" value="${requestScope.paymentSuccess}" />
    <c:set var="courseTitle" value="${requestScope.courseTitle}" />

    <div class="page">
        <div class="shell">
            <header class="hero">
                 <div class="hero-row">
                    <h1 class="title">
                        <i class="bi bi-credit-card-2-front me-2"></i>
                        <c:choose>
                            <c:when test="${paymentSuccess}">Hoàn tất</c:when>
                            <c:otherwise>Thanh toán</c:otherwise>
                        </c:choose>
                    </h1>
                     <c:if test="${not empty currentUser and not paymentSuccess}">
                         <div class="actions">
                             <a href="${ctx}/course-details?id=${param.courseId}" class="btn btn-outline">
                                 <i class="bi bi-arrow-left-short me-1"></i>Quay lại
                             </a>
                         </div>
                    </c:if>
                </div>
                <p class="muted m-0">
                    <c:choose>
                         <c:when test="${paymentSuccess}">Cảm ơn bạn đã đăng ký khóa học!</c:when>
                         <c:otherwise>Xác nhận khoá học và hoàn tất thanh toán an toàn.</c:otherwise>
                    </c:choose>
                </p>
            </header>

            <main class="body">
                 <c:if test="${not empty error}">
                     <div class="alert alert-danger">${error}</div>
                 </c:if>

                 <c:if test="${empty currentUser and not paymentSuccess}">
                    <div class="card">
                      <div class="card-body">
                        <div class="d-flex align-items-center">
                          <i class="bi bi-shield-lock fs-1 me-3"></i>
                          <div>
                            <div class="fw-semibold">Đăng nhập để tiếp tục thanh toán</div>
                            <div class="small text-muted">
                              Vui lòng đăng nhập hoặc đăng ký trước khi tiếp tục.
                            </div>
                          </div>
                        </div>
                        <hr class="my-3" />
                        <div class="d-flex gap-2">
                          <a href="${pageContext.request.contextPath}/signin?redirect=${pageContext.request.contextPath}/checkout?courseId=${param.courseId}" class="btn btn-solid">Đăng nhập</a>
                          <a href="${pageContext.request.contextPath}/signup?redirect=${pageContext.request.contextPath}/checkout?courseId=${param.courseId}" class="btn btn-outline">Đăng ký</a>
                          <a href="${pageContext.request.contextPath}/course-details?id=${param.courseId}" class="btn btn-outline ms-auto">
                            Quay lại khoá học
                          </a>
                        </div>
                      </div>
                    </div>
                 </c:if>

                 <c:if test="${not empty currentUser and not paymentSuccess}">
                    <div class="grid-2">
                        <section class="card">
                             <div class="card-head"><div class="card-title">Khoá học</div></div>
                            <div class="card-body">
                                <c:choose>
                                     <c:when test="${not empty course}">
                                         <div class="course">
                                             <img src="${course.image.startsWith('/') ? pageContext.request.contextPath : ''}${course.image}"
                                                  alt="${course.title}" class="thumb"
                                                  onerror="this.onerror=null; this.src='https://placehold.co/600x400/EFEFEF/AAAAAA&text=No+Image';"/>
                                             <div class="info">
                                                 <div class="name"><c:out value="${course.title}"/></div>
                                                 <div class="small text-muted">ID: ${course.id}</div>
                                                 <div class="price">
                                                     <c:choose>
                                                         <c:when test="${course.type == 'FREE'}">Miễn phí</c:when>
                                                         <c:otherwise><fmt:formatNumber value="${course.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></c:otherwise>
                                                     </c:choose>
                                                 </div>
                                             </div>
                                         </div>
                                         <div class="sep"></div>
                                         <div class="field">
                                             <label class="lbl" for="gatewaySelect">Cổng thanh toán</label>
                                             <select class="form-select" id="gatewaySelect" name="gateway" form="paymentForm">
                                                 <option value="VNPAY" ${selectedGateway == 'VNPAY' ? 'selected' : ''}>VNPAY</option>
                                             </select>
                                         </div>
                                     </c:when>
                                     <c:otherwise>
                                         <div class="alert alert-warning">Không thể tải thông tin khoá học.</div>
                                     </c:otherwise>
                                </c:choose>
                            </div>
                        </section>

                        <section class="card highlight">
                            <div class="card-head"><div class="card-title">Tóm tắt đơn hàng</div></div>
                            <div class="card-body">
                                <c:set var="displayPrice" value="${course.type == 'FREE' ? 0 : course.price}" />
                                <ul class="summary">
                                    <li class="row">
                                        <span>Tạm tính</span>
                                        <b><fmt:formatNumber value="${displayPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/></b>
                                    </li>
                                    <li class="row">
                                        <span>Phí xử lý</span>
                                        <b>0₫</b>
                                    </li>
                                    <li class="row total">
                                        <span>Tổng thanh toán</span>
                                        <b class="text-success"><fmt:formatNumber value="${displayPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/></b>
                                    </li>
                                </ul>

                                <form action="${pageContext.request.contextPath}/checkout" method="post" id="paymentForm">
                                    <input type="hidden" name="courseId" value="${course.id}">
                                    <button type="submit" class="btn btn-solid w-100 mt-2"
                                            ${empty course or isDiscontinued or not empty error ? 'disabled' : ''}>
                                        <i class="bi bi-cart-check me-1"></i>
                                        Tiến hành thanh toán
                                    </button>
                                </form>

                                <div class="benefits">
                                    <div class="b-item"><i class="bi bi-star"></i> Truy cập trọn đời nội dung khoá</div>
                                    <div class="b-item"><i class="bi bi-cloud-arrow-down"></i> Tài liệu, mã nguồn đính kèm</div>
                                    <div class="b-item"><i class="bi bi-headset"></i> Hỗ trợ nhanh trong giờ làm việc</div>
                                </div>
                            </div>
                        </section>
                    </div>
                 </c:if>

                 <c:if test="${paymentSuccess}">
                    <div class="text-center p-4">
                    </div>
                 </c:if>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.all.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const form = document.getElementById('paymentForm');
            const submitButton = form ? form.querySelector('button[type="submit"]') : null;
            const isPaymentSuccess = ${not empty paymentSuccess and paymentSuccess};

            if (form && submitButton) {
                form.addEventListener('submit', () => {
                    if (!submitButton.disabled) {
                        submitButton.disabled = true;
                        submitButton.innerHTML = `
                            <span class="spinner-border spinner-border-sm me-2" role="status"></span>
                            Đang xử lý...
                        `;
                    }
                });
            }

            if (isPaymentSuccess) {
                const courseTitle = "${fn:escapeXml(fn:escapeXml(courseTitle))}";
                const userCoursesUrl = "${ctx}/user/courses";
                const homeUrl = "${ctx}/home";

                Swal.fire({
                  icon: 'success',
                  title: 'Thanh toán thành công!',
                  html: `Bạn đã đăng ký thành công khóa học <b>${courseTitle}</b>.`,
                  showCancelButton: true,
                  confirmButtonText: '<i class="bi bi-collection-play"></i> Xem khóa học của tôi',
                  cancelButtonText: '<i class="bi bi-house"></i> Về trang chủ',
                  confirmButtonColor: '#198754',
                  cancelButtonColor: '#6c757d',
                  allowOutsideClick: false,
                  allowEscapeKey: false
                }).then((result) => {
                  if (result.isConfirmed) {
                    window.location.href = userCoursesUrl;
                  } else if (result.dismiss === Swal.DismissReason.cancel) {
                    window.location.href = homeUrl;
                  }
                });

                 const grid = document.querySelector('.grid-2');
                 if (grid) {
                    grid.classList.add('checkout-hidden');
                 }
                 const errorAlert = document.querySelector('.alert-danger');
                 if(errorAlert){
                     errorAlert.classList.add('checkout-hidden');
                 }
            }
        });
    </script>
</body>
</html>