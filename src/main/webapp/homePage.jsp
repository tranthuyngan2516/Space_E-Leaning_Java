<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@taglib uri="http://java.sun.com/jstl/fmt_rt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Trang Chủ - Space E-Learning</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<link href="${pageContext.request.contextPath}/assets/css/homePage.css" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/header.css" />

</head>
<jsp:include page="/layout/header.jsp"/>

<body>

    <div class="home-container">
        <div class="container-fluid p-0">
            <div id="homeCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="5000">
                <div class="carousel-indicators">
                    <button type="button" data-bs-target="#homeCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                    <button type="button" data-bs-target="#homeCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
                    <button type="button" data-bs-target="#homeCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
                </div>
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <div class="slide-wrapper">
                             <div class="container h-100">
                                <div class="row h-100 align-items-center">
                                    <div class="col-md-6 slide-text">
                                        <h2 class="display-5 fw-bold">Khám Phá Lộ Trình Java</h2>
                                        <p class="lead my-3">Lộ trình học Java chuyên sâu, từ cơ bản đến nâng cao.</p>
                                        <a href="#" class="btn slide-btn">Xem Lộ Trình</a>
                                    </div>
                                    <div class="col-md-6 text-center slide-gfx">
                                        <img src="${pageContext.request.contextPath}/images/Java_Roadmap_HomePic.png" alt="Java Roadmap" class="img-fluid slide-image"/>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="carousel-item">
                       <div class="slide-wrapper">
                            <div class="container h-100">
                                <div class="row h-100 align-items-center">
                                     <div class="col-md-6 slide-text">
                                        <h2 class="display-5 fw-bold">Học Lập Trình Online</h2>
                                        <p class="lead my-3">Các khoá học đa dạng, chất lượng cao, thực chiến.</p>
                                        <a href="#" class="btn slide-btn">Đăng Ký Ngay</a>
                                    </div>
                                    <div class="col-md-6 text-center slide-gfx">
                                        <img src="${pageContext.request.contextPath}/images/carousel-1.jpg" alt="Carousel 1" class="img-fluid slide-image"/>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="carousel-item">
                         <div class="slide-wrapper">
                            <div class="container h-100">
                                <div class="row h-100 align-items-center">
                                    <div class="col-md-6 slide-text">
                                        <h2 class="display-5 fw-bold">Cộng Đồng Hỗ Trợ</h2>
                                        <p class="lead my-3">Tham gia cộng đồng để trao đổi, học hỏi và phát triển.</p>
                                        <a href="#" class="btn slide-btn">Tham Gia</a>
                                    </div>
                                    <div class="col-md-6 text-center slide-gfx">
                                        <img src="${pageContext.request.contextPath}/images/carousel-2.jpg" alt="Carousel 2" class="img-fluid slide-image"/>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <button class="carousel-control-prev" type="button" data-bs-target="#homeCarousel" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Previous</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#homeCarousel" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Next</span>
                </button>
            </div>
        </div>

        <main>
            <div class="container my-5" id="courses">

                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>

                <c:set var="courses" value="${requestScope.courses}" />

                <c:choose>
                    <c:when test="${empty courses and empty error}">
                         <div class="alert alert-info">Chưa có khoá học nào được tìm thấy.</div>
                    </c:when>
                    <c:otherwise>
                        <section id="pro-courses" class="mb-5">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h2 class="section-title">
                                    Khoá học nổi bật
                                    <span class="badge bg-primary">MỚI</span>
                                </h2>
                            </div>
                            <div class="row">
                                <c:set var="paidCount" value="0" />
                                <c:forEach var="course" items="${courses}">
                                    <c:if test="${course.type == 'PAID' and paidCount < 3}">
                                        <div class="col-12 col-sm-6 col-lg-4 mb-4">
                                            <div class="course-item">
                                                <a href="${pageContext.request.contextPath}/course-details?id=${course.id}" class="course-link">
                                                    <div class="course-thumbnail">
                                                        <img src="${course.image.startsWith('/') ? pageContext.request.contextPath : ''}${course.image}"
                                                             alt="${course.title}" class="course-image" loading="lazy"
                                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/placeholder-16x9.jpg';" />
                                                    </div>
                                                    <div class="course-body">
                                                        <h5 class="course-title">${course.title}</h5>
                                                        <div class="course-price">
                                                            <span class="price-new">
                                                                <fmt:formatNumber value="${course.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                                            </span>
                                                        </div>
                                                    </div>
                                                </a>
                                            </div>
                                        </div>
                                        <c:set var="paidCount" value="${paidCount + 1}" />
                                    </c:if>
                                </c:forEach>
                            </div>
                            <c:if test="${paidCount == 0}">
                                <div class="text-center text-muted py-3">Hiện chưa có khoá học trả phí nào.</div>
                            </c:if>
                        </section>

                        <section id="free-courses" class="mb-5">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h2 class="section-title">Khoá học miễn phí</h2>
                            </div>
                            <div class="row">
                                <c:set var="freeCount" value="0" />
                                <c:forEach var="course" items="${courses}">
                                    <c:if test="${course.type == 'FREE'}">
                                        <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                             <div class="course-item">
                                                 <a href="${pageContext.request.contextPath}/course-details?id=${course.id}" class="course-link">
                                                    <div class="course-thumbnail">
                                                        <img src="${course.image.startsWith('/') ? pageContext.request.contextPath : ''}${course.image}"
                                                             alt="${course.title}" class="course-image" loading="lazy"
                                                             onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/placeholder-16x9.jpg';" />
                                                    </div>
                                                    <div class="course-body">
                                                        <h5 class="course-title">${course.title}</h5>
                                                        <div class="course-price">
                                                            <span class="price-free">Miễn phí</span>
                                                        </div>
                                                    </div>
                                                </a>
                                            </div>
                                        </div>
                                        <c:set var="freeCount" value="${freeCount + 1}" />
                                    </c:if>
                                </c:forEach>
                            </div>
                             <c:if test="${freeCount == 0}">
                                <div class="text-center text-muted py-3">Hiện chưa có khoá học miễn phí nào.</div>
                            </c:if>
                        </section>

                        <section id="blog-posts" class="my-5 pt-3">
                           <div class="d-flex justify-content-between align-items-center mb-4">
                               <h2 class="section-title">Bài viết nổi bật</h2>
                               <a href="#" class="view-all-link">Xem tất cả ></a>
                           </div>
                           <div class="row">
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                    <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/FFF1F2/EC4899?text=Blog+Post" alt="Bài viết 1"/></div>
                                        <div class="post-body"><h5 class="post-title">Tổng hợp các sản phẩm của học viên</h5><div class="post-meta"><span>Admin</span><span class="dot-divider">&middot;</span><span>8 phút đọc</span></div></div>
                                    </a>
                               </div>
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                   <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/ECFDF5/10B981?text=ES6" alt="Bài viết 2"/></div>
                                        <div class="post-body"><h5 class="post-title">[Phần 1] Tạo dự án ReactJS với Webpack</h5><div class="post-meta"><span>Admin</span><span class="dot-divider">&middot;</span><span>12 phút đọc</span></div></div>
                                   </a>
                               </div>
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                   <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/F3F4F6/1F2937?text=GitHub" alt="Bài viết 3"/></div>
                                        <div class="post-body"><h5 class="post-title">Cách đưa code lên GitHub và tạo GitHub Pages</h5><div class="post-meta"><span>Võ Minh Kha</span><span class="dot-divider">&middot;</span><span>4 phút đọc</span></div></div>
                                   </a>
                               </div>
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                   <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/FDFBFB/444444?text=Ký+sự" alt="Bài viết 4"/></div>
                                        <div class="post-body"><h5 class="post-title">Ký sự ngày thứ 25 học ở F8</h5><div class="post-meta"><span>Sơn Sơn</span><span class="dot-divider">&middot;</span><span>1 phút đọc</span></div></div>
                                   </a>
                               </div>
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                   <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/ECF2FF/4338CA?text=Tài+nguyên" alt="Bài viết 5"/></div>
                                        <div class="post-body"><h5 class="post-title">Các nguồn tài nguyên hữu ích cho 1 front-end developer</h5><div class="post-meta"><span>Dương Vương</span><span class="dot-divider">&middot;</span><span>2 phút đọc</span></div></div>
                                   </a>
                               </div>
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                   <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/F0FDFA/0D9488?text=Thời+gian" alt="Bài viết 6"/></div>
                                        <div class="post-body"><h5 class="post-title">Thời gian và Động lực</h5><div class="post-meta"><span>Dono Ngô</span><span class="dot-divider">&middot;</span><span>6 phút đọc</span></div></div>
                                   </a>
                               </div>
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                   <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/FFFBEB/F59E0B?text=English" alt="Bài viết 7"/></div>
                                        <div class="post-body"><h5 class="post-title">Tổng hợp tài liệu tự học tiếng anh cơ bản</h5><div class="post-meta"><span>Trang Lê Thanh</span><span class="dot-divider">&middot;</span><span>10 phút đọc</span></div></div>
                                   </a>
                               </div>
                               <div class="col-12 col-sm-6 col-md-4 col-lg-3 mb-4">
                                   <a href="#" class="blog-post-card">
                                        <div class="post-thumbnail"><img src="https://placehold.co/600x400/EFF6FF/3B82F6?text=Học+tập" alt="Bài viết 8"/></div>
                                        <div class="post-body"><h5 class="post-title">Học như thế nào là phù hợp?</h5><div class="post-meta"><span>Ngọc Tien Pham</span><span class="dot-divider">&middot;</span><span>4 phút đọc</span></div></div>
                                   </a>
                               </div>
                           </div>
                        </section>
                    </c:otherwise>
                </c:choose>
            </div>
        </main>
    </div>
<jsp:include page="/layout/footer.jsp"/>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>