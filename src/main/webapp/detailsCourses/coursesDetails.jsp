<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<c:url var="courseDetailsUrl" value="/course-details">
  <c:param name="id" value="${empty course ? param.id : course.id}" />
</c:url>

<c:url var="signinForCommentUrl" value="/signin">
  <c:param name="redirect" value="${courseDetailsUrl}#commentForm" />
</c:url>

<c:url var="signinUrl" value="/signin">
  <c:param name="redirect" value="${courseDetailsUrl}" />
</c:url>

<c:url var="signinUrl2" value="/signin">
  <c:param name="redirect" value="${courseDetailsUrl}" />
</c:url>

<c:url var="checkoutUrl" value="/checkout">
  <c:param name="courseId" value="${empty course ? '' : course.id}" />
</c:url>
<c:url var="checkoutUrl2" value="/checkout">
  <c:param name="courseId" value="${empty course ? '' : course.id}" />
</c:url>
<c:url var="checkoutUrl3" value="/checkout">
  <c:param name="courseId" value="${empty course ? '' : course.id}" />
</c:url>

<c:url var="postActionUrl" value="${fn:contains(pageContext.request.servletPath, '/admin/') ? '/admin/course-details' : '/course-details'}" />

<c:set var="rawImg" value="${empty course ? '' : course.image}" />
<c:choose>
  <c:when test="${empty rawImg}">
    <c:set var="imgCourse" value="${ctx}/images/placeholder-16x9.jpg" />
  </c:when>
  <c:when test="${fn:startsWith(rawImg,'http://') or fn:startsWith(rawImg,'https://')}">
    <c:set var="imgCourse" value="${rawImg}" />
  </c:when>
  <c:when test="${fn:startsWith(rawImg,'/')}">
    <c:set var="imgCourse" value="${ctx}${rawImg}" />
  </c:when>
  <c:otherwise>
    <c:set var="imgCourse" value="${ctx}/${rawImg}" />
  </c:otherwise>
</c:choose>

<!DOCTYPE html>
<html>
<head>
  <title><c:out value="${empty course ? 'Chi tiết khoá học' : course.title}"/> - Chi tiết khoá học</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
  <link rel="stylesheet" href="${ctx}/assets/css/header.css" />

  <style>
    .page-wrap { margin-top: 84px; }
    .hero { min-height: 320px; position: relative; background: #0b2e23; }
    .hero-bg { position: absolute; inset: 0; background-size: cover; background-position: center; transform: scale(1.06); filter: saturate(1.05) contrast(1.03) brightness(0.95); }
    .hero-mask { position: absolute; inset: 0; background: radial-gradient(1200px 600px at 10% -10%, rgba(25, 135, 84, 0.35), transparent 60%), radial-gradient(1000px 700px at 120% 20%, rgba(13, 110, 253, 0.22), transparent 55%), linear-gradient(180deg, rgba(0, 0, 0, 0.12), rgba(0, 0, 0, 0.22)); }
    .hero-inner { position: relative; z-index: 2; }
    .title-wrap { display: inline-block; padding: 0.4rem 0.7rem; border-radius: 0.7rem; background: linear-gradient(90deg, rgba(0, 0, 0, 0.55), rgba(0, 0, 0, 0.28)); border: 1px solid rgba(255, 255, 255, 0.22); box-shadow: 0 8px 30px rgba(0, 0, 0, 0.25); }
    .title-glow { color: #f9fafb; text-shadow: 0 6px 18px rgba(0, 0, 0, 0.24), 0 0 16px rgba(16, 185, 129, 0.22); }
    .badge-soft { background: rgba(255, 255, 255, 0.15); color: #fff; border: 1px solid rgba(255, 255, 255, 0.2); }
    .bubble { position: absolute; border-radius: 50%; filter: blur(6px); z-index: 1; opacity: 0.35; }
    .b1 { width: 220px; height: 220px; right: -60px; top: -40px; background: radial-gradient(circle at 30% 30%, #22c55e, #0ea5e9); animation: float 9s ease-in-out infinite; }
    .b2 { width: 160px; height: 160px; left: -40px; bottom: -40px; background: radial-gradient(circle at 30% 30%, #0ea5e9, #22c55e); animation: float 11s ease-in-out infinite reverse; }
    @keyframes float { 0%, 100% { transform: translateY(0); } 50% { transform: translateY(-12px); } }
    .chip { background: rgba(255, 255, 255, 0.1); color: #fff; border: 1px solid rgba(255, 255, 255, 0.2); padding: 0.5rem 0.75rem; border-radius: 999px; backdrop-filter: blur(4px); }
    .chip-free { background: rgba(34, 197, 94, 0.18); border-color: rgba(34, 197, 94, 0.35); }
    .chip-paid { background: rgba(255, 193, 7, 0.18); border-color: rgba(255, 193, 7, 0.4); }
    .chip-on { background: rgba(34, 197, 94, 0.18); border-color: rgba(34, 197, 94, 0.4); color: #d1fae5; }
    .chip-off { background: rgba(244, 63, 94, 0.18); border-color: rgba(244, 63, 94, 0.45); color: #ffe4e6; }
    .glass { background: rgba(255, 255, 255, 0.08); border: 1px solid rgba(255, 255, 255, 0.2); backdrop-filter: blur(10px); }
    .text-free { color: #22c55e; }
    .btn-shine { position: relative; overflow: hidden; }
    .btn-shine::after { content: ""; position: absolute; inset: -200%; transform: skewX(-20deg); background: linear-gradient(90deg, transparent 40%, rgba(255, 255, 255, 0.4), transparent 60%); animation: shine 2.6s ease-in-out infinite; }
    @keyframes shine { 0% { left: -120%; } 100% { left: 120%; } }
    .shadow-xs { box-shadow: 0 0.25rem 0.75rem rgba(0, 0, 0, 0.06); }
    .buybar { position: sticky; bottom: 0; z-index: 1030; background: linear-gradient(180deg, rgba(0, 0, 0, 0), rgba(0, 0, 0, 0.35)), #0f3a2d; color: #fff; border-top: 1px solid rgba(255, 255, 255, 0.15); }
    .text-white-75 { color: rgba(255, 255, 255, 0.75); }
    .fw-black { font-weight: 900; }
    .comment-replies { border-left: 3px solid #e9ecef; padding-left: 1.5rem; margin-left: 1rem; }
    .comment-actions { opacity: 0.7; transition: opacity 0.2s; }
    .comment-item:hover .comment-actions { opacity: 1; }
    <c:if test="${viewType == 'admin'}">
      .navbar, .footer { display: none !important; }
      .page-wrap { margin-top: 0 !important; }
    </c:if>
  </style>
</head>
<body>
  <c:if test="${viewType != 'admin'}">
    <jsp:include page="/layout/header.jsp"/>
  </c:if>

  <div class="container-xxl page-wrap">
    <c:if test="${not empty error}">
      <div class="alert alert-danger my-4">${error}</div>
    </c:if>

    <c:if test="${empty error and not empty course}">
      <!-- Hero Section -->
      <section class="card border-0 rounded-4 shadow hero overflow-hidden">
        <div class="hero-bg" style="background-image: url('${imgCourse}')"></div>
        <div class="hero-mask"></div>
        <div class="bubble b1"></div>
        <div class="bubble b2"></div>

        <div class="hero-inner container py-5">
          <div class="row align-items-center g-4">
            <div class="col-lg-8 text-white">
              <div class="d-inline-flex align-items-center gap-2 mb-2">
                <span class="badge badge-soft px-3 py-2">
                  <i class="bi bi-magic me-1"></i> New release
                </span>
              </div>

              <h1 class="display-5 fw-bold mb-2 title-glow title-wrap">
                <i class="bi bi-journal-bookmark me-2"></i>
                <c:out value="${course.title}"/>
              </h1>

              <p class="lead text-white-75 mb-3">
                <c:choose>
                  <c:when test="${not empty course.description}">
                    <c:out value="${fn:substring(course.description, 0, 140)}"/>
                  </c:when>
                  <c:otherwise>
                    Khoá học chất lượng, cập nhật thường xuyên, hướng dẫn thực chiến.
                  </c:otherwise>
                </c:choose>
              </p>

              <div class="d-flex flex-wrap gap-2">
                <span class="chip ${course.type == 'FREE' ? 'chip-free' : 'chip-paid'}">
                  <i class="bi bi-tag me-1"></i>${fn:toUpperCase(course.type)}
                </span>
                <span class="chip">
                  <i class="bi bi-tv me-1"></i>${course.mode}
                </span>
                <span class="chip">
                  <i class="bi bi-translate me-1"></i>${course.language}
                </span>
                <span class="chip">
                  <i class="bi bi-grid me-1"></i>${empty course.category ? 'Other' : course.category}
                </span>
                <span class="chip ${course.status == 'DISCONTINUED' ? 'chip-off' : 'chip-on'}">
                  <i class="bi ${course.status == 'DISCONTINUED' ? 'bi-slash-circle' : 'bi-check2-circle'}"></i>
                  ${course.status == 'DISCONTINUED' ? 'Ngừng bán' : 'Còn bán'}
                </span>
              </div>
            </div>

            <div class="col-lg-4">
              <div class="glass p-4 rounded-4 text-center">
                <div class="text-white-75 small mb-1">Giá</div>
                <div class="display-6 fw-black price mb-3 ${course.type == 'FREE' ? 'text-free' : 'text-danger'}">
                  <c:choose>
                    <c:when test="${course.type == 'FREE'}">Miễn phí</c:when>
                    <c:otherwise><fmt:formatNumber value="${course.price}" pattern="#,###"/>đ</c:otherwise>
                  </c:choose>
                </div>

                <c:if test="${viewType == 'admin'}">
                  <div class="alert alert-dark-subtle py-2 px-3 mb-0 rounded-3 text text-warning">
                    Admin đang xem • Trạng thái: <b>${course.status == 'DISCONTINUED' ? 'Ngừng bán' : 'Còn bán'}</b>
                  </div>
                </c:if>

                <c:if test="${viewType != 'admin'}">
                  <c:choose>
                    <c:when test="${owned}">
                      <button class="btn btn-outline-success w-100 fw-semibold text-light" disabled>
                        <i class="bi bi-check2-circle me-1"></i> Bạn đã sở hữu khoá học này
                      </button>
                    </c:when>

                    <c:when test="${course.status == 'DISCONTINUED'}">
                      <button class="btn btn-outline-light w-100 fw-semibold" disabled>
                        <i class="bi bi-slash-circle me-1"></i> Ngừng bán
                      </button>
                    </c:when>

                    <c:otherwise>
                      <c:choose>
                        <c:when test="${viewType == 'student'}">
                          <a href="${checkoutUrl}" class="btn btn-success w-100 fw-semibold btn-shine">
                            <i class="bi ${course.type == 'FREE' ? 'bi-person-plus' : 'bi-cart-check'}"></i>
                            <span class="ms-1">
                              <c:choose>
                                <c:when test="${course.type == 'FREE'}">Đăng ký miễn phí</c:when>
                                <c:otherwise>Mua ngay</c:otherwise>
                              </c:choose>
                            </span>
                          </a>
                        </c:when>

                         <c:when test="${viewType == 'public'}">
                          <a href="${signinUrl}" class="btn btn-success w-100 fw-semibold btn-shine">
                            <i class="bi ${course.type == 'FREE' ? 'bi-person-plus' : 'bi-cart-check'}"></i>
                            <span class="ms-1">
                              <c:choose>
                                <c:when test="${course.type == 'FREE'}">Đăng ký miễn phí</c:when>
                                <c:otherwise>Mua ngay</c:otherwise>
                              </c:choose>
                            </span>
                          </a>
                        </c:when> 
                      </c:choose>
                    </c:otherwise>
                  </c:choose>
                </c:if>
              </div>
            </div>
          </div>
        </div>
      </section>

      <div class="row g-4 mt-4">
        <div class="col-lg-8">
          <!-- Course Description -->
          <div class="card border-0 rounded-4 shadow-sm mb-4">
            <div class="card-body p-4">
              <h5 class="mb-3 text-secondary">
                <i class="bi bi-bullseye me-2"></i>Giới thiệu khoá học
              </h5>
              <p class="text-muted mb-0" style="white-space: pre-wrap;">
                <c:choose>
                  <c:when test="${not empty course.description}">
                    <c:out value="${course.description}" />
                  </c:when>
                  <c:otherwise>Khoá học đang cập nhật mô tả.</c:otherwise>
                </c:choose>
              </p>
            </div>
          </div>

          <div class="card border-0 rounded-4 shadow-sm mb-4">
            <div class="card-body p-4">
              <h5 class="mb-3 text-success">
                <i class="bi bi-list-ul me-2"></i>Bạn sẽ học những gì?
              </h5>

              <div class="accordion" id="curriculum">
                <c:choose>
                  <c:when test="${not empty course.category}">
                    <c:choose>
                      <c:when test="${course.category == 'Java' || fn:contains(fn:toLowerCase(course.title), 'java')}">
                        <!-- Java Curriculum -->
                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c0">
                              <i class="bi bi-layers me-2 text-info"></i>Java Core & Fundamentals
                            </button>
                          </h2>
                          <div id="c0" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">OOP Principles & Design Patterns</li>
                                <li class="py-1">Collections Framework & Data Structures</li>
                                <li class="py-1">Exception Handling & Multithreading</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c1">
                              <i class="bi bi-layers me-2 text-info"></i>Spring Framework
                            </button>
                          </h2>
                          <div id="c1" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Spring Boot & Dependency Injection</li>
                                <li class="py-1">REST API Development</li>
                                <li class="py-1">Spring Security & Data JPA</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c2">
                              <i class="bi bi-layers me-2 text-info"></i>Advanced Topics
                            </button>
                          </h2>
                          <div id="c2" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Microservices Architecture</li>
                                <li class="py-1">Docker & Cloud Deployment</li>
                                <li class="py-1">Performance Optimization</li>
                              </ol>
                            </div>
                          </div>
                        </div>
                      </c:when>

                      <c:when test="${course.category == 'Database' || fn:contains(fn:toLowerCase(course.title), 'database') || fn:contains(fn:toLowerCase(course.title), 'sql')}">
                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c0">
                              <i class="bi bi-layers me-2 text-info"></i>Database Fundamentals
                            </button>
                          </h2>
                          <div id="c0" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Relational Database Concepts</li>
                                <li class="py-1">SQL Queries & Joins</li>
                                <li class="py-1">Normalization & Indexing</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c1">
                              <i class="bi bi-layers me-2 text-info"></i>Advanced SQL & Optimization
                            </button>
                          </h2>
                          <div id="c1" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Stored Procedures & Functions</li>
                                <li class="py-1">Query Performance Tuning</li>
                                <li class="py-1">Transaction Management</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c2">
                              <i class="bi bi-layers me-2 text-info"></i>Database Administration
                            </button>
                          </h2>
                          <div id="c2" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Backup & Recovery Strategies</li>
                                <li class="py-1">Security & User Management</li>
                                <li class="py-1">Monitoring & Maintenance</li>
                              </ol>
                            </div>
                          </div>
                        </div>
                      </c:when>

                      <c:when test="${course.category == 'DevOps' || fn:contains(fn:toLowerCase(course.title), 'docker') || fn:contains(fn:toLowerCase(course.title), 'kubernetes') || fn:contains(fn:toLowerCase(course.title), 'microservice')}">
                        <!-- DevOps Curriculum -->
                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c0">
                              <i class="bi bi-layers me-2 text-info"></i>Containerization & Orchestration
                            </button>
                          </h2>
                          <div id="c0" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Docker Fundamentals & Best Practices</li>
                                <li class="py-1">Kubernetes Architecture & Components</li>
                                <li class="py-1">Container Networking & Storage</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c1">
                              <i class="bi bi-layers me-2 text-info"></i>CI/CD & Automation
                            </button>
                          </h2>
                          <div id="c1" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Jenkins Pipeline & GitLab CI</li>
                                <li class="py-1">Infrastructure as Code (Terraform)</li>
                                <li class="py-1">Automated Testing & Deployment</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c2">
                              <i class="bi bi-layers me-2 text-info"></i>Monitoring & Security
                            </button>
                          </h2>
                          <div id="c2" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Logging & Monitoring Tools</li>
                                <li class="py-1">Security Best Practices</li>
                                <li class="py-1">Performance Optimization</li>
                              </ol>
                            </div>
                          </div>
                        </div>
                      </c:when>

                      <c:when test="${course.category == 'Security' || fn:contains(fn:toLowerCase(course.title), 'security')}">
                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c0">
                              <i class="bi bi-layers me-2 text-info"></i>Security Fundamentals
                            </button>
                          </h2>
                          <div id="c0" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Cryptography & Encryption</li>
                                <li class="py-1">Authentication & Authorization</li>
                                <li class="py-1">Network Security Principles</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c1">
                              <i class="bi bi-layers me-2 text-info"></i>Web Application Security
                            </button>
                          </h2>
                          <div id="c1" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">OWASP Top 10 Vulnerabilities</li>
                                <li class="py-1">Secure Coding Practices</li>
                                <li class="py-1">API Security & Protection</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c2">
                              <i class="bi bi-layers me-2 text-info"></i>Advanced Security Topics
                            </button>
                          </h2>
                          <div id="c2" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Penetration Testing & Ethical Hacking</li>
                                <li class="py-1">Security Monitoring & Incident Response</li>
                                <li class="py-1">Compliance & Security Standards</li>
                              </ol>
                            </div>
                          </div>
                        </div>
                      </c:when>

                      <c:otherwise>
                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c0">
                              <i class="bi bi-layers me-2 text-info"></i>Giới thiệu & nền tảng
                            </button>
                          </h2>
                          <div id="c0" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Tổng quan kiến trúc</li>
                                <li class="py-1">Khi nào nên dùng</li>
                                <li class="py-1">Best practices cơ bản</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c1">
                              <i class="bi bi-layers me-2 text-info"></i>Thiết kế & phát triển
                            </button>
                          </h2>
                          <div id="c1" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Tổ chức module/service</li>
                                <li class="py-1">Giao tiếp giữa service</li>
                                <li class="py-1">Thiết kế CSDL</li>
                              </ol>
                            </div>
                          </div>
                        </div>

                        <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                          <h2 class="accordion-header">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c2">
                              <i class="bi bi-layers me-2 text-info"></i>Triển khai & vận hành
                            </button>
                          </h2>
                          <div id="c2" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                            <div class="accordion-body">
                              <ol class="mb-0 small text-muted ps-3">
                                <li class="py-1">Docker/K8s</li>
                                <li class="py-1">Giám sát & logging</li>
                                <li class="py-1">CI/CD cơ bản</li>
                              </ol>
                            </div>
                          </div>
                        </div>
                      </c:otherwise>
                    </c:choose>
                  </c:when>
                  <c:otherwise>
                    <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                      <h2 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c0">
                          <i class="bi bi-layers me-2 text-info"></i>Giới thiệu & nền tảng
                        </button>
                      </h2>
                      <div id="c0" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                        <div class="accordion-body">
                          <ol class="mb-0 small text-muted ps-3">
                            <li class="py-1">Tổng quan kiến trúc</li>
                            <li class="py-1">Khi nào nên dùng</li>
                            <li class="py-1">Best practices cơ bản</li>
                          </ol>
                        </div>
                      </div>
                    </div>

                    <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                      <h2 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c1">
                          <i class="bi bi-layers me-2 text-info"></i>Thiết kế & phát triển
                        </button>
                      </h2>
                      <div id="c1" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                        <div class="accordion-body">
                          <ol class="mb-0 small text-muted ps-3">
                            <li class="py-1">Tổ chức module/service</li>
                            <li class="py-1">Giao tiếp giữa service</li>
                            <li class="py-1">Thiết kế CSDL</li>
                          </ol>
                        </div>
                      </div>
                    </div>

                    <div class="accordion-item rounded-3 overflow-hidden border-0 shadow-xs mb-2">
                      <h2 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#c2">
                          <i class="bi bi-layers me-2 text-info"></i>Triển khai & vận hành
                        </button>
                      </h2>
                      <div id="c2" class="accordion-collapse collapse" data-bs-parent="#curriculum">
                        <div class="accordion-body">
                          <ol class="mb-0 small text-muted ps-3">
                            <li class="py-1">Docker/K8s</li>
                            <li class="py-1">Giám sát & logging</li>
                            <li class="py-1">CI/CD cơ bản</li>
                          </ol>
                        </div>
                      </div>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>
          </div>

          <div class="card border-0 rounded-4 shadow-sm">
            <div class="card-body p-4">
              <h5 class="mb-3 text-secondary">Bình luận</h5>

              <c:if test="${viewType == 'public'}">
                <div class="alert alert-light border">
                  Bạn phải <a href="${signinForCommentUrl}">đăng nhập</a> để gửi bình luận.
                </div>
              </c:if>

              <c:if test="${viewType == 'student' and not owned}">
                <div class="alert alert-warning d-flex align-items-center justify-content-between">
                  <span>Bạn cần <b>mua/đăng ký</b> khoá học để bình luận.</span>
                  <a href="${checkoutUrl2}" class="btn btn-sm btn-success">
                    <c:choose>
                      <c:when test="${course.type == 'FREE'}">Đăng ký ngay</c:when>
                      <c:otherwise>Mua ngay</c:otherwise>
                    </c:choose>
                  </a>
                </div>
              </c:if>

              <c:if test="${(viewType == 'admin') or (viewType == 'student' and owned)}">
                <form id="commentForm" class="mb-4" method="post" action="${postActionUrl}">
                  <input type="hidden" name="action" value="add">
                  <input type="hidden" name="courseId" value="${course.id}">
                  <input type="hidden" name="anchor" value="#commentForm">
                  <textarea name="text" class="form-control" rows="3" placeholder="Viết bình luận…" required></textarea>
                  <c:if test="${not empty commentError}">
                    <div class="text-danger small mt-2">${commentError}</div>
                  </c:if>
                  <div class="text-end mt-2">
                    <button class="btn btn-primary">Gửi bình luận</button>
                  </div>
                </form>
              </c:if>

              <c:choose>
                <c:when test="${not empty commentsError}">
                  <div class="alert alert-danger py-2">${commentsError}</div>
                </c:when>
                <c:when test="${empty comments}">
                  <div class="text-muted">Chưa có bình luận nào.</div>
                </c:when>
                <c:otherwise>
                  <div class="comments-list">
                    <c:forEach var="comment" items="${comments}">
                      <c:if test="${empty comment.parentId}">
                        <div class="comment-item mb-4">
                          <div class="d-flex">
                            <c:choose>
                              <c:when test="${not empty comment.user.avatar}">
                                <img src="${comment.user.avatar}" class="rounded-circle me-3" width="40" height="40"
                                     onerror="this.src='${ctx}/images/Avatar.jpg'">
                              </c:when>
                              <c:otherwise>
                                <img src="${ctx}/images/Avatar.jpg" class="rounded-circle me-3" width="40" height="40">
                              </c:otherwise>
                            </c:choose>

                            <div class="flex-grow-1">
                              <div class="d-flex align-items-center gap-2 flex-wrap">
                                <strong>@${not empty comment.user.username ? comment.user.username : 'user'}</strong>
                                <c:if test="${comment.user.role == 'admin'}">
                                  <span class="badge bg-danger">ADMIN</span>
                                </c:if>
                                <small class="text-muted">${comment.timeAgo}</small>

                                <c:if test="${viewType == 'admin'}">
                                  <div class="ms-auto">
                                    <form method="post" action="${postActionUrl}" class="d-inline">
                                      <input type="hidden" name="action" value="delete">
                                      <input type="hidden" name="commentId" value="${comment.id}">
                                      <input type="hidden" name="courseId" value="${course.id}">
                                      <button type="submit" class="btn btn-sm btn-outline-danger" onclick="return confirm('Xoá bình luận này?')">
                                        <i class="bi bi-trash"></i>
                                      </button>
                                    </form>
                                  </div>
                                </c:if>
                              </div>

                              <div class="mt-1" style="word-break: break-word">
                                ${comment.text}
                              </div>

                              <div class="mt-2 d-flex align-items-center gap-2 comment-actions">
                                <form method="post" action="${postActionUrl}" class="d-inline">
                                  <input type="hidden" name="action" value="like">
                                  <input type="hidden" name="commentId" value="${comment.id}">
                                  <input type="hidden" name="courseId" value="${course.id}">
                                  <button type="submit" class="btn btn-sm btn-outline-secondary">
                                    <i class="bi bi-hand-thumbs-up"></i>
                                    <span class="ms-1">${comment.likes}</span>
                                  </button>
                                </form>

                                <c:if test="${(viewType == 'admin') or (viewType == 'student' and owned)}">
                                  <button class="btn btn-sm btn-outline-secondary" onclick="toggleReplyBox(${comment.id})">
                                    <i class="bi bi-reply"></i> Trả lời
                                  </button>
                                </c:if>
                              </div>

                              <div id="reply-${comment.id}" class="mt-3" style="display: none;">
                                <form method="post" action="${postActionUrl}">
                                  <input type="hidden" name="action" value="reply">
                                  <input type="hidden" name="courseId" value="${course.id}">
                                  <input type="hidden" name="parentId" value="${comment.id}">
                                  <textarea name="text" rows="2" class="form-control" placeholder="Viết trả lời…" required></textarea>
                                  <div class="text-end mt-2 d-flex gap-2 justify-content-end">
                                    <button type="button" class="btn btn-light btn-sm" onclick="toggleReplyBox(${comment.id})">Huỷ</button>
                                    <button type="submit" class="btn btn-success btn-sm">Gửi</button>
                                  </div>
                                </form>
                              </div>

                              <div class="comment-replies mt-3">
                                <c:forEach var="reply" items="${comments}">
                                  <c:if test="${reply.parentId == comment.id}">
                                    <div class="comment-item mb-3">
                                      <div class="d-flex">
                                        <c:choose>
                                          <c:when test="${not empty reply.user.avatar}">
                                            <img src="${reply.user.avatar}" class="rounded-circle me-2" width="32" height="32"
                                                 onerror="this.src='${ctx}/images/Avatar.jpg'">
                                          </c:when>
                                          <c:otherwise>
                                            <img src="${ctx}/images/Avatar.jpg" class="rounded-circle me-2" width="32" height="32">
                                          </c:otherwise>
                                        </c:choose>

                                        <div class="flex-grow-1">
                                          <div class="d-flex align-items-center gap-2 flex-wrap">
                                            <strong>@${not empty reply.user.username ? reply.user.username : 'user'}</strong>
                                            <c:if test="${reply.user.role == 'admin'}">
                                              <span class="badge bg-info">ADMIN</span>
                                            </c:if>
                                            <small class="text-muted">${reply.timeAgo}</small>

                                            <c:if test="${viewType == 'admin'}">
                                              <div class="ms-auto">
                                                <form method="post" action="${postActionUrl}" class="d-inline">
                                                  <input type="hidden" name="action" value="delete">
                                                  <input type="hidden" name="commentId" value="${reply.id}">
                                                  <input type="hidden" name="courseId" value="${course.id}">
                                                  <button type="submit" class="btn btn-sm btn-outline-danger" onclick="return confirm('Xoá bình luận này?')">
                                                    <i class="bi bi-trash"></i>
                                                  </button>
                                                </form>
                                              </div>
                                            </c:if>
                                          </div>

                                          <div class="mt-1" style="word-break: break-word">
                                            ${reply.text}
                                          </div>

                                          <div class="mt-2 d-flex align-items-center gap-2 comment-actions">
                                            <form method="post" action="${postActionUrl}" class="d-inline">
                                              <input type="hidden" name="action" value="like">
                                              <input type="hidden" name="commentId" value="${reply.id}">
                                              <input type="hidden" name="courseId" value="${course.id}">
                                              <button type="submit" class="btn btn-sm btn-outline-secondary">
                                                <i class="bi bi-hand-thumbs-up"></i>
                                                <span class="ms-1">${reply.likes}</span>
                                              </button>
                                            </form>
                                          </div>
                                        </div>
                                      </div>
                                    </div>
                                  </c:if>
                                </c:forEach>
                              </div>
                            </div>
                          </div>
                        </div>
                      </c:if>
                    </c:forEach>
                  </div>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>

        <div class="col-lg-4 d-none d-lg-block">
          <div class="card border-0 rounded-4 shadow-sm position-sticky" style="top: 96px">
            <div class="card-body p-4">
              <h6 class="text-secondary mb-3">
                <i class="bi bi-info-circle me-1"></i>Thông tin nhanh
              </h6>
              <ul class="list-unstyled small mb-0">
                <li class="mb-2"><i class="bi bi-check-circle text-success me-2"></i>Truy cập trọn đời</li>
                <li class="mb-2"><i class="bi bi-check-circle text-success me-2"></i>Cập nhật nội dung liên tục</li>
                <li class="mb-2"><i class="bi bi-check-circle text-success me-2"></i>Cộng đồng hỗ trợ</li>
              </ul>
            </div>
          </div>
        </div>
      </div>

      <c:if test="${viewType != 'admin'}">
        <div class="buybar d-lg-none">
          <div class="container d-flex align-items-center justify-content-between py-2">
            <div class="fw-bold">
              <span class="small text-white-50">Giá</span>
              <div class="text-white h5 m-0">
                <c:choose>
                  <c:when test="${course.type == 'FREE'}">Miễn phí</c:when>
                  <c:otherwise><fmt:formatNumber value="${course.price}" pattern="#,###"/>đ</c:otherwise>
                </c:choose>
              </div>
            </div>

            <div>
              <c:choose>
                <c:when test="${owned}">
                  <button class="btn btn-outline-light btn-sm px-3" disabled>
                    <i class="bi bi-check2-circle me-1"></i> Đã sở hữu
                  </button>
                </c:when>
                <c:when test="${course.status == 'DISCONTINUED'}">
                  <button class="btn btn-outline-light btn-sm px-3" disabled>
                    <i class="bi bi-slash-circle me-1"></i> Ngừng bán
                  </button>
                </c:when>
                <c:when test="${viewType == 'student'}">
                  <a href="${checkoutUrl3}" class="btn btn-light btn-sm px-3 fw-semibold">
                    <c:choose>
                      <c:when test="${course.type == 'FREE'}">Đăng ký</c:when>
                      <c:otherwise>Mua ngay</c:otherwise>
                    </c:choose>
                  </a>
                </c:when>
                <c:when test="${viewType == 'public'}">
                  <a href="${signinUrl2}" class="btn btn-light btn-sm px-3 fw-semibold">
                    <c:choose>
                      <c:when test="${course.type == 'FREE'}">Đăng ký</c:when>
                      <c:otherwise>Mua ngay</c:otherwise>
                    </c:choose>
                  </a>
                </c:when>
              </c:choose>
            </div>
          </div>
        </div>
      </c:if>
    </c:if>
  </div>

  <c:if test="${viewType != 'admin'}">
    <jsp:include page="/layout/footer.jsp"/>
  </c:if>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    function toggleReplyBox(id) {
      const el = document.getElementById('reply-' + id);
      if (el) el.style.display = el.style.display === 'none' ? 'block' : 'none';
    }

    <c:if test="${not empty param.anchor}">
      window.addEventListener('load', function() {
        const anchor = document.querySelector('${param.anchor}');
        if (anchor) anchor.scrollIntoView({ behavior: 'smooth' });
      });
    </c:if>

    (function(){
      var url='${imgCourse}';
      var testImg=new Image();
      testImg.onerror=function(){
        var heroBg=document.querySelector('.hero-bg');
        if (heroBg) heroBg.style.backgroundImage="url('${ctx}/images/placeholder-16x9.jpg')";
      };
      testImg.src=url;
    })();
  </script>
</body>
</html>
