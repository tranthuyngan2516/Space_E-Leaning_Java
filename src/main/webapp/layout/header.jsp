<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="uri" value="${pageContext.request.requestURI}" />

<c:set var="variant" value="${empty param.variant ? 'full' : param.variant}" />

<c:set var="currentUser" value="${sessionScope.currentUser}" />
<c:set var="role" value="${not empty sessionScope.role ? sessionScope.role : (not empty currentUser ? currentUser.role : '')}" />
<c:set var="isAuthenticated" value="${not empty currentUser}" />
<c:set var="isStudent" value="${isAuthenticated and role == 'student'}" />
<c:set var="displayName" value="${not empty currentUser.username ? currentUser.username : (not empty currentUser.email ? currentUser.email : 'User')}" />

<nav class="app-nav">
  <div class="container-fluid nav-inner">
    <a class="brand" href="${ctx}/home">
      <img src="${ctx}/images/Purple_Planet_Logo.png" alt="Logo" class="brand-logo" />
      <span class="brand-name">Space E-Learning</span>
    </a>

    <c:if test="${variant == 'full'}">
      <ul class="links">
        <li>
          <a class="${fn:endsWith(uri,'/home') ? 'router-link-active' : ''}" href="${ctx}/home">Trang chủ</a>
        </li>
        <li>
          <a class="${fn:contains(uri,'/courses') ? 'router-link-active' : ''}" href="${ctx}/courses">Khoá học</a>
        </li>
        <li>
          <a class="${fn:contains(uri,'/about') ? 'router-link-active' : ''}" href="${ctx}/aboutus">Giới thiệu</a>
        </li>
        <li>
          <a class="${fn:contains(uri,'/contact') ? 'router-link-active' : ''}" href="${ctx}/contact">Liên hệ</a>
        </li>
      </ul>
    </c:if>

    <div class="actions">
      <c:choose>
        <c:when test="${isStudent}">
          <div class="dropdown">
            <button class="user-btn" type="button" data-bs-toggle="dropdown" aria-expanded="false" title="Tài khoản">
              <i class="bi bi-person-circle me-2"></i>
              <span class="user-name">${displayName}</span>
              <i class="bi bi-caret-down-fill ms-2 caret"></i>
            </button>
            <ul class="dropdown-menu dropdown-menu-end">
              <li>
                <a class="dropdown-item" href="${ctx}/user/account">
                  <i class="bi bi-person-gear me-2"></i> Quản lý tài khoản
                </a>
              </li>
              <li><hr class="dropdown-divider" /></li>
              <li>
                <form action="${ctx}/logout" method="post" class="px-2 py-1 m-0">
                  <button type="submit" class="dropdown-item">
                    <i class="bi bi-box-arrow-right me-2"></i> Đăng xuất
                  </button>
                </form>
             
              </li>
            </ul>
          </div>
        </c:when>
        <c:otherwise>
          <a href="${ctx}/signup" class="btn-ghost">Đăng ký</a>
          <a href="${ctx}/signin" class="btn-solid text text-dark">Đăng nhập</a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</nav>
