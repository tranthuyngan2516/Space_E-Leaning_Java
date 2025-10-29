<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="card shadow-sm my-courses">
    <div class="card-body">
        <div class="d-flex align-items-center mb-3">
            <h5 class="mb-0">Khoá học của tôi</h5>
            <span class="text-muted ms-2">(${requestScope.totalEnrollments})</span>
        </div>

        <c:choose>
            <c:when test="${requestScope.loading}">
                <div class="text-center text-muted py-5">Đang tải…</div>
            </c:when>
            
            <c:when test="${not empty requestScope.error}">
                <div class="alert alert-danger">${requestScope.error}</div>
            </c:when>
            
            <c:when test="${empty requestScope.enrollments}">
                <div class="text-center text-muted py-5">
                    Chưa có khoá học nào.
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="grid">
                    <c:forEach var="enrollment" items="${requestScope.enrollments}">
                        <c:set var="course" value="${enrollment.course}" />
                        <c:if test="${not empty course}">
                            <article class="course-card card border-0 shadow-sm position-relative">
                                <c:set var="isDiscontinued" value="${course.status == 'DISCONTINUED'}" />
                                <span class="status-badge ${isDiscontinued ? 'status-off' : 'status-on'}">
                                    ${isDiscontinued ? 'Ngừng bán' : 'Còn bán'}
                                </span>

                                <c:choose>
                                    <c:when test="${not empty course.image}">
                                        <c:set var="courseImage" value="${course.image}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="courseImage" value="/images/Avatar.jpg" />
                                    </c:otherwise>
                                </c:choose>
                                
                            
                                <img src="${pageContext.request.contextPath}${courseImage}"
								     alt="${course.title}"
								     class="thumb"
								     loading="lazy"
								     onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/Avatar.jpg';" />

                                <div class="card-body d-flex flex-column">
                                    <h6 class="title fw-semibold mb-2" title="${course.title}">
                                        <c:choose>
                                            <c:when test="${not empty course.title && course.title != '#null'}">
                                                ${course.title}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Khóa học chưa có tiêu đề</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </h6>
                                    
                                   
									<small class="text-muted mb-3">
									    Mua ngày: 
									    <c:if test="${not empty enrollment.purchasedAt}">
									        <jsp:useBean id="purchasedDate" class="java.util.Date" />
									        <c:set target="${purchasedDate}" property="time" value="${enrollment.purchasedAt}" />
									        <fmt:formatDate value="${purchasedDate}" pattern="dd/MM/yyyy HH:mm" />
									    </c:if>
									    <c:if test="${empty enrollment.purchasedAt}">
									        <span class="text-muted">Chưa cập nhật</span>
									    </c:if>
									</small>
                                    
                                 
                                    <a href="${pageContext.request.contextPath}/course-details?id=${course.id}"
                                       class="btn btn-outline-success mt-auto w-100">
                                        Vào học
                                    </a>
                                </div>
                            </article>
                        </c:if>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<style>
.my-courses {
    min-width: 0;
}
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
    gap: 1.5rem;
}
.course-card {
    display: flex;
    flex-direction: column;
    height: 100%; 
    overflow: hidden;
    border-radius: 0.5rem;
    transition: box-shadow 0.3s ease, transform 0.3s ease;
}
.course-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15) !important;
}
.thumb {
    display: block;
    width: 100%;
    aspect-ratio: 16 / 9;
    object-fit: cover;
    transition: transform 0.3s ease;
}
.course-card:hover .thumb {
    transform: scale(1.05);
}
.card-body {
    padding: 1rem;
    min-width: 0;
}
.title {
    display: -webkit-box;
    -webkit-box-orient: vertical;
    overflow: hidden;
    word-break: break-word;
    -webkit-line-clamp: 2;
    font-size: 1rem;
    line-height: 1.4;
    min-height: 2.8em; 
    margin-bottom: 0.5rem;
}
.status-badge {
    position: absolute;
    top: 0.75rem;
    left: 0.75rem;
    z-index: 2;
    padding: 0.25em 0.6em;
    border-radius: 0.25rem;
    font-size: 0.75rem;
    font-weight: 600;
    color: #fff;
    text-shadow: 0 1px 1px rgba(0,0,0,0.25);
}
.status-on {
    background-color: rgba(25, 135, 84, 0.9); 
}
.status-off {
    background-color: rgba(108, 117, 125, 0.9);
}
.card-body small {
    font-size: 0.8rem;
    margin-bottom: 0.75rem;
}
.btn-outline-success {
    font-weight: 500;
}
</style>