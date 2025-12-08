<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html>
<head>
    <title>Khóa học</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="${ctx}/assets/css/header.css" />

    <style>
        .mt-navbar { /* margin-top: 84px; */ }
        .course-card img { width: 100%; aspect-ratio: 16/9; object-fit: cover; }
        .course-card.compact .card-body { padding: 0.5rem !important; }
        .course-card.compact .card-title { font-size: 0.95rem; line-height: 1.2; }
        .btn-xs { padding: 0.15rem 0.35rem; font-size: 0.8rem; border-radius: 0.35rem; }
        .course-card:hover { transform: translateY(-2px); transition: transform 0.15s ease, box-shadow 0.15s ease; box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.08) !important; }
        .clamp-2 { display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        /* Link styling */
        a.text-decoration-none { color: inherit; }
        a.text-decoration-none:hover { color: inherit; }
    </style>
</head>
<body>
    <jsp:include page="/layout/header.jsp"/>

    <main class="mt-navbar">
        <div class="container py-3">
            
            <form action="${ctx}/courses" method="get">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
                    <div class="d-flex align-items-center gap-2">
                        <i class="bi bi-layers-fill text-success fs-4"></i>
                        <h2 class="m-0 fw-bold">Khoá học</h2>
                        <span class="text-muted ms-2">(${totalCourses})</span>
                    </div>
                    <div class="d-flex gap-2">
                        <select name="sortBy" class="form-select form-select-sm" onchange="this.form.submit()">
                            <option value="newest" ${pSort == 'newest' ? 'selected' : ''}>Mới nhất</option>
                            <option value="price_asc" ${pSort == 'price_asc' ? 'selected' : ''}>Giá thấp → cao</option>
                            <option value="price_desc" ${pSort == 'price_desc' ? 'selected' : ''}>Giá cao → thấp</option>
                            <option value="title_asc" ${pSort == 'title_asc' ? 'selected' : ''}>A → Z</option>
                        </select>
                        <a href="${ctx}/courses" class="btn btn-outline-secondary btn-sm">
                            <i class="bi bi-arrow-clockwise me-1"></i> Reset
                        </a>
                    </div>
                </div>

                <div class="row g-3 mb-3">
                    <div class="col-md-3">
                        <div class="form-floating">
                            <select name="type" class="form-select" onchange="this.form.submit()">
                                <option value="">Tất cả</option>
                                <option value="FREE" ${pType == 'FREE' ? 'selected' : ''}>Miễn phí</option>
                                <option value="PAID" ${pType == 'PAID' ? 'selected' : ''}>Trả phí</option>
                            </select>
                            <label><i class="bi bi-tag-fill me-1"></i>Thể loại</label>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="form-floating">
                            <select name="mode" class="form-select" onchange="this.form.submit()">
                                <option value="">Tất cả</option>
                                <option value="self-paced" ${pMode == 'self-paced' ? 'selected' : ''}>Tự học</option>
                                <option value="instructor_led" ${pMode == 'instructor_led' ? 'selected' : ''}>Có giảng viên</option>
                            </select>
                            <label><i class="bi bi-tv-fill me-1"></i>Hình thức</label>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="form-floating">
                            <select name="language" class="form-select" onchange="this.form.submit()">
                                <option value="">Tất cả</option>
                                <option value="vi" ${pLang == 'vi' ? 'selected' : ''}>Tiếng Việt</option>
                                <option value="en" ${pLang == 'en' ? 'selected' : ''}>Tiếng Anh</option>
                            </select>
                            <label><i class="bi bi-globe2 me-1"></i>Ngôn ngữ</label>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="input-group h-100">
                            <span class="input-group-text"><i class="bi bi-search"></i></span>
                            <input name="search" type="text" class="form-control"
                                   placeholder="Tìm kiếm..." value="${fn:escapeXml(pSearch)}">
                            <button class="btn btn-primary" type="submit">Tìm</button>
                        </div>
                    </div>
                </div>
            </form>

            <c:if test="${not empty param.success}">
                <div class="alert alert-success d-flex align-items-center" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i>
                    <div>${fn:escapeXml(param.success)}</div>
                </div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger d-flex align-items-center" role="alert">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    <div>${fn:escapeXml(error)}</div>
                </div>
            </c:if>

            <div id="coursesContainer">
                <c:choose>
                    <c:when test="${empty groupedCourses}">
                        <div class="alert alert-info d-flex align-items-center" role="alert">
                            <i class="bi bi-info-circle-fill me-2"></i>
                            <div>Không tìm thấy khóa học nào phù hợp.</div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="entry" items="${groupedCourses}">
                            <section class="mb-4">
                                <div class="d-flex align-items-center justify-content-between mb-2">
                                    <div class="d-flex align-items-center gap-2">
                                        <span class="badge rounded-pill text-bg-success">${entry.key}</span>
                                        <small class="text-muted">(${fn:length(entry.value)})</small>
                                    </div>
                                </div>
                                
                                <div class="row g-2">
                                    <c:forEach var="course" items="${entry.value}">
                                        <div class="col-6 col-md-4 col-lg-3 col-xl-2">
                                            
                                            <c:url var="detailUrl" value="${isAdmin ? '/admin/course-details' : '/course-details'}">
                                                <c:param name="id" value="${course.id}"/>
                                            </c:url>
                                            <c:url var="editUrl" value="/admin/edit-course">
                                                <c:param name="id" value="${course.id}"/>
                                            </c:url>

                                            <a href="${detailUrl}" class="text-decoration-none">
                                                <article class="card h-100 border-0 shadow-sm course-card compact">
                                                    <div class="position-relative">
                                                        <c:choose>
                                                            <c:when test="${fn:startsWith(course.image, 'http')}">
                                                                <img src="${fn:escapeXml(course.image)}" class="card-img-top rounded-top" loading="lazy" alt="${fn:escapeXml(course.title)}">
                                                            </c:when>
                                                            <c:otherwise>
                                                                <img src="${ctx}${course.image}" class="card-img-top rounded-top" loading="lazy" alt="${fn:escapeXml(course.title)}"
                                                                     onerror="this.src='${ctx}/images/help-folder.jpg'">
                                                            </c:otherwise>
                                                        </c:choose>

                                                        <jsp:useBean id="now" class="java.util.Date" />
                                                        <c:if test="${course.createdAt != null && (now.time - course.createdAt) < (1000 * 60 * 60 * 24 * 14)}">
                                                            <span class="badge text-bg-danger position-absolute top-0 start-0 m-1">NEW</span>
                                                        </c:if>

                                                        <span class="badge bg-danger text-light position-absolute bottom-0 end-0 m-1">
                                                            <c:choose>
                                                                <c:when test="${course.price == 0}">Miễn phí</c:when>
                                                                <c:otherwise>
                                                                    <fmt:setLocale value="vi_VN"/>
                                                                    <fmt:formatNumber value="${course.price}" type="currency" maxFractionDigits="0"/>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </div>

                                                    <div class="card-body p-2 d-flex flex-column">
                                                        <h6 class="card-title mb-1 text-truncate text-dark" title="${fn:escapeXml(course.title)}">
                                                            ${fn:escapeXml(course.title)}
                                                        </h6>
                                                        <div class="small text-muted mb-1">
                                                            <span class="me-2"><i class="bi bi-layers"></i> ${entry.key}</span>
                                                            <span class="me-2">
                                                                <i class="bi bi-tv"></i>
                                                                <c:choose>
                                                                    <c:when test="${course.mode == 'instructor_led'}">Có GV</c:when>
                                                                    <c:otherwise>${course.mode}</c:otherwise>
                                                                </c:choose>
                                                            </span>
                                                            <span>
                                                                <i class="bi bi-translate"></i>
                                                                <c:choose>
                                                                    <c:when test="${course.language == 'vi'}">🇻🇳 VI</c:when>
                                                                    <c:when test="${course.language == 'en'}">🇬🇧 EN</c:when>
                                                                    <c:otherwise>${course.language}</c:otherwise>
                                                                </c:choose>
                                                            </span>
                                                        </div>
                                                        <p class="card-text text-muted small clamp-2 mb-2" title="${fn:escapeXml(course.description)}">
                                                            ${fn:escapeXml(course.description)}
                                                        </p>

                                                        <c:if test="${isAdmin}">
                                                            <div class="d-flex justify-content-between align-items-center mt-auto">
                                                                <a href="${editUrl}" class="btn btn-outline-success btn-xs">
                                                                    <i class="bi bi-pencil"></i>
                                                                </a>
                                                                <a href="${detailUrl}" class="btn btn-outline-secondary btn-xs">
                                                                    <i class="bi bi-eye-fill"></i>
                                                                </a>
                                                            </div>
                                                        </c:if>
                                                    </div>
                                                </article>
                                            </a>
                                        </div>
                                    </c:forEach>
                                </div>
                            </section>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        if (new URLSearchParams(window.location.search).has('success')) {
            const url = new URL(window.location);
            url.searchParams.delete('success');
            window.history.replaceState({}, '', url);
        }
    </script>
</body>
</html>