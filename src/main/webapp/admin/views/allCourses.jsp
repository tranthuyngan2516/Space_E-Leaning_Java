<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:useBean id="now" class="java.util.Date" />

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Danh sách Khóa học</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <style>
    .btn-xs { --bs-btn-padding-y: 0.15rem; --bs-btn-padding-x: 0.35rem; --bs-btn-font-size: 0.8rem; border-radius: 0.35rem; }
    .course-card:hover { transform: translateY(-2px); transition: transform 0.15s ease, box-shadow 0.15s ease; box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.08) !important; }
    .clamp-2 { display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
    .course-card.discontinued { filter: grayscale(1); opacity: 0.85; }
    .course-card img { width: 100%; aspect-ratio: 16/9; object-fit: cover; }
    .course-card.compact .card-body { padding: 0.5rem !important; }
    .course-card.compact .card-title { font-size: 0.95rem; line-height: 1.2; }
    a.text-decoration-none { color: inherit; }
  </style>
</head>
<body>

  <main class="mt-navbar">
    <div class="container py-3">

      <c:if test="${not empty param.success}">
        <div class="alert alert-success d-flex align-items-center alert-dismissible fade show" role="alert">
          <i class="bi bi-check-circle-fill me-2"></i>
          <div><c:out value="${param.success}"/></div>
          <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
      </c:if>

      <c:if test="${not empty error}">
        <div class="alert alert-danger d-flex align-items-center" role="alert">
          <i class="bi bi-exclamation-triangle-fill me-2"></i>
          <div><c:out value="${error}"/></div>
        </div>
      </c:if>

      <form action="${ctx}/admin/allcourses" method="get">
          <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
            <div class="d-flex align-items-center gap-2">
              <i class="bi bi-layers-fill text-success fs-4"></i>
              <h2 class="m-0 fw-bold">Khoá học</h2>
              <span class="text-muted ms-2">(${totalResults})</span>
            </div>
            <div class="d-flex gap-2">
              <select name="sortBy" class="form-select form-select-sm" style="min-width: 150px;" onchange="this.form.submit()">
                <option value="newest" ${paramSort == 'newest' ? 'selected' : ''}>Mới nhất</option>
                <option value="price_asc" ${paramSort == 'price_asc' ? 'selected' : ''}>Giá thấp → cao</option>
                <option value="price_desc" ${paramSort == 'price_desc' ? 'selected' : ''}>Giá cao → thấp</option>
                <option value="title_asc" ${paramSort == 'title_asc' ? 'selected' : ''}>A → Z</option>
              </select>
              <a href="${ctx}/admin/allcourses" class="btn btn-outline-secondary btn-sm">
                <i class="bi bi-arrow-clockwise me-1"></i> Reset
              </a>
            </div>
          </div>

          <div class="row g-3 mb-3">
            <div class="col-md-3">
              <div class="form-floating">
                <select name="type" class="form-select" onchange="this.form.submit()">
                  <option value="">Tất cả</option>
                  <option value="FREE" ${paramType == 'FREE' ? 'selected' : ''}>Miễn phí</option>
                  <option value="PAID" ${paramType == 'PAID' ? 'selected' : ''}>Trả phí</option>
                </select>
                <label><i class="bi bi-tag-fill me-1"></i>Thể loại</label>
              </div>
            </div>
            <div class="col-md-3">
              <div class="form-floating">
                <select name="mode" class="form-select" onchange="this.form.submit()">
                  <option value="">Tất cả</option>
                  <option value="self-paced" ${paramMode == 'self-paced' ? 'selected' : ''}>Tự học</option>
                  <option value="instructor_led" ${paramMode == 'instructor_led' ? 'selected' : ''}>Có giảng viên</option>
                </select>
                <label><i class="bi bi-tv-fill me-1"></i>Hình thức</label>
              </div>
            </div>
            <div class="col-md-3">
              <div class="form-floating">
                <select name="language" class="form-select" onchange="this.form.submit()">
                  <option value="">Tất cả</option>
                  <option value="vi" ${paramLang == 'vi' ? 'selected' : ''}>Tiếng Việt</option>
                  <option value="en" ${paramLang == 'en' ? 'selected' : ''}>Tiếng Anh</option>
                </select>
                <label><i class="bi bi-globe2 me-1"></i>Ngôn ngữ</label>
              </div>
            </div>
            <div class="col-md-3">
              <div class="input-group h-100">
                <span class="input-group-text"><i class="bi bi-search"></i></span>
                <input name="search" type="text" class="form-control" placeholder="Tìm kiếm..." value="${fn:escapeXml(paramSearch)}">
                <button type="submit" class="btn btn-primary">Tìm</button>
              </div>
            </div>
          </div>
      </form>

      <c:if test="${not empty freeCourses}">
        <section class="mb-4">
            <div class="d-flex align-items-center gap-2 mb-2">
                <span class="badge rounded-pill text-bg-info">Miễn phí</span>
                <small class="text-muted">(${fn:length(freeCourses)})</small>
            </div>
            <div class="row g-2">
                <c:forEach var="c" items="${freeCourses}">
                    <div class="col-6 col-md-4 col-lg-3 col-xl-2">
                        <c:url var="detailUrl" value="/admin/course-details"><c:param name="id" value="${c.id}"/></c:url>
						<c:url var="editUrl" value="/admin/edit"><c:param name="id" value="${c.id}"/></c:url>                        
                        <article class="card h-100 border-0 shadow-sm course-card compact">
                            <div class="position-relative">
                                <c:choose>
                                    <c:when test="${fn:startsWith(c.image, 'http')}">
                                        <img src="${fn:escapeXml(c.image)}" class="card-img-top rounded-top" loading="lazy">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${ctx}${c.image}" class="card-img-top rounded-top" loading="lazy" onerror="this.src='${ctx}/images/placeholder-16x9.jpg'">
                                    </c:otherwise>
                                </c:choose>
                                <c:if test="${c.createdAt != null && (now.time - c.createdAt) < (14 * 24 * 60 * 60 * 1000)}">
                                    <span class="badge text-bg-danger position-absolute top-0 start-0 m-1">NEW</span>
                                </c:if>
                                <span class="badge bg-success-subtle text-success-emphasis position-absolute bottom-0 end-0 m-1">Miễn phí</span>
                            </div>
                            <div class="card-body p-2 d-flex flex-column">
                                <h6 class="card-title mb-1 text-truncate" title="${fn:escapeXml(c.title)}">
                                    <a href="${detailUrl}" class="text-decoration-none text-dark">${fn:escapeXml(c.title)}</a>
                                </h6>
                                <div class="small text-muted mb-1">
                                    <span class="me-2"><i class="bi bi-layers"></i> ${c.category}</span>
                                    <span><i class="bi bi-translate"></i> ${c.language}</span>
                                </div>
                                <p class="card-text text-muted small clamp-2 mb-2">${fn:escapeXml(c.description)}</p>
                                <div class="d-flex justify-content-between align-items-center mt-auto gap-1">
                                    <a href="${editUrl}" class="btn btn-outline-success btn-xs"><i class="bi bi-pencil"></i></a>
                                    <a href="${detailUrl}" class="btn btn-outline-secondary btn-xs"><i class="bi bi-eye-fill"></i></a>
                                </div>
                            </div>
                        </article>
                    </div>
                </c:forEach>
            </div>
        </section>
      </c:if>

      <c:if test="${not empty paidCourses}">
        <section class="mb-4">
            <div class="d-flex align-items-center gap-2 mb-2">
                <span class="badge rounded-pill text-bg-success">Trả phí</span>
                <small class="text-muted">(${fn:length(paidCourses)})</small>
            </div>
            <div class="row g-2">
                <c:forEach var="c" items="${paidCourses}">
                    <div class="col-6 col-md-4 col-lg-3 col-xl-2">
                        <c:url var="detailUrl" value="/admin/course-details"><c:param name="id" value="${c.id}"/></c:url>
                        <c:url var="editUrl" value="/admin/edit"><c:param name="id" value="${c.id}"/></c:url>
                        
                        <article class="card h-100 border-0 shadow-sm course-card compact">
                            <div class="position-relative">
                                <c:choose>
                                    <c:when test="${fn:startsWith(c.image, 'http')}">
                                        <img src="${fn:escapeXml(c.image)}" class="card-img-top rounded-top" loading="lazy">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${ctx}${c.image}" class="card-img-top rounded-top" loading="lazy" onerror="this.src='${ctx}/images/placeholder-16x9.jpg'">
                                    </c:otherwise>
                                </c:choose>
                                <c:if test="${c.createdAt != null && (now.time - c.createdAt) < (14 * 24 * 60 * 60 * 1000)}">
                                    <span class="badge text-bg-danger position-absolute top-0 start-0 m-1">NEW</span>
                                </c:if>
                                <span class="badge bg-danger text-light position-absolute bottom-0 end-0 m-1">
                                    <fmt:setLocale value="vi_VN"/>
                                    <fmt:formatNumber value="${c.price}" type="currency" maxFractionDigits="0"/>
                                </span>
                            </div>
                            <div class="card-body p-2 d-flex flex-column">
                                <h6 class="card-title mb-1 text-truncate" title="${fn:escapeXml(c.title)}">
                                    <a href="${detailUrl}" class="text-decoration-none text-dark">${fn:escapeXml(c.title)}</a>
                                </h6>
                                <div class="small text-muted mb-1">
                                    <span class="me-2"><i class="bi bi-layers"></i> ${c.category}</span>
                                    <span><i class="bi bi-translate"></i> ${c.language}</span>
                                </div>
                                <p class="card-text text-muted small clamp-2 mb-2">${fn:escapeXml(c.description)}</p>
                                <div class="d-flex justify-content-between align-items-center mt-auto gap-1">
                                    <a href="${editUrl}" class="btn btn-outline-success btn-xs"><i class="bi bi-pencil"></i></a>
                                    <a href="${detailUrl}" class="btn btn-outline-secondary btn-xs"><i class="bi bi-eye-fill"></i></a>
                                </div>
                            </div>
                        </article>
                    </div>
                </c:forEach>
            </div>
        </section>
      </c:if>

      <c:if test="${not empty discontinuedCourses}">
        <section class="mb-2">
            <div class="d-flex align-items-center gap-2 mb-2">
                <span class="badge rounded-pill text-bg-secondary">Ngừng bán</span>
                <small class="text-muted">(${fn:length(discontinuedCourses)})</small>
            </div>
            <div class="row g-2">
                <c:forEach var="c" items="${discontinuedCourses}">
                    <div class="col-6 col-md-4 col-lg-3 col-xl-2">
                        <c:url var="detailUrl" value="/admin/course-details"><c:param name="id" value="${c.id}"/></c:url>
                        <c:url var="editUrl" value="/admin/edit"><c:param name="id" value="${c.id}"/></c:url>
                        
                        <article class="card h-100 border-0 shadow-sm course-card compact discontinued">
                            <div class="position-relative">
                                <c:choose>
                                    <c:when test="${fn:startsWith(c.image, 'http')}">
                                        <img src="${fn:escapeXml(c.image)}" class="card-img-top rounded-top" loading="lazy">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${ctx}${c.image}" class="card-img-top rounded-top" loading="lazy" onerror="this.src='${ctx}/images/placeholder-16x9.jpg'">
                                    </c:otherwise>
                                </c:choose>
                                <span class="badge text-bg-secondary position-absolute top-0 start-0 m-1">NGỪNG BÁN</span>
                            </div>
                            <div class="card-body p-2 d-flex flex-column">
                                <h6 class="card-title mb-1 text-truncate" title="${fn:escapeXml(c.title)}">
                                    <a href="${detailUrl}" class="text-decoration-none text-muted">${fn:escapeXml(c.title)}</a>
                                </h6>
                                <p class="card-text text-muted small clamp-2 mb-2">${fn:escapeXml(c.description)}</p>
                                <div class="d-flex justify-content-between align-items-center mt-auto gap-1">
                                    <a href="${editUrl}" class="btn btn-outline-success btn-xs"><i class="bi bi-pencil"></i></a>
                                    <a href="${detailUrl}" class="btn btn-outline-secondary btn-xs"><i class="bi bi-eye-fill"></i></a>
                                </div>
                            </div>
                        </article>
                    </div>
                </c:forEach>
            </div>
        </section>
      </c:if>

      <c:if test="${totalResults == 0}">
        <div class="text-center text-muted py-5">
            <i class="bi bi-emoji-frown fs-1 d-block mb-3"></i>
            Không tìm thấy khoá học nào phù hợp với bộ lọc hiện tại.
        </div>
      </c:if>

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