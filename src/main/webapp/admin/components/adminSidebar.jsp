<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<aside id="admin-sidebar" class="admin-sidebar" data-collapsed="false" data-drawer-open="false">
  <div class="sidebar-header">
    <div class="brand">
      <i class="bi bi-shield-check"></i>
      <span class="brand-text">Admin Dashboard</span>
    </div>
  </div>

  <div class="sidebar-line"></div>

  <nav class="sidebar-scroll">
    <ul class="menu">
      <c:choose>
        <c:when test="${not empty menuTop}">
          <c:forEach var="it" items="${menuTop}">
            <li>
              <a class="menu-item ${fn:endsWith(pageContext.request.requestURI, it.href) ? 'is-active' : ''}"
                 href="${ctx}${it.href}" title="${it.label}">
                <i class="bi ${it.icon}"></i>
                <span class="menu-text">${it.label}</span>
              </a>
            </li>
          </c:forEach>
        </c:when>

        <c:otherwise>
          	<li>
			  <a class="menu-item ${fn:endsWith(pageContext.request.requestURI, '/admin/admin-panel') ? 'is-active' : ''}"
			     href="${ctx}/admin/panel" title="Tổng quan">
			    <i class="bi bi-speedometer2"></i><span class="menu-text">Tổng quan</span>
			  </a>
			</li>
			
			<li>
			  <a class="menu-item ${fn:endsWith(pageContext.request.requestURI, '/admin/all-courses') ? 'is-active' : ''}"
			     href="${ctx}/admin/allcourses" title="Khoá học">
			    <i class="bi bi-journal"></i><span class="menu-text">Khoá học</span>
			  </a>
			</li>
			
			<li>
			  <a class="menu-item ${fn:endsWith(pageContext.request.requestURI, '/admin/course-create') ? 'is-active' : ''}"
			     href="${ctx}/admin/edit" title="Tạo khoá học">
			    <i class="bi bi-plus-square"></i><span class="menu-text">Tạo khoá học</span>
			  </a>
			</li>
			
			<li>
			  <a class="menu-item ${fn:endsWith(pageContext.request.requestURI, '/admin/students') ? 'is-active' : ''}"
			     href="${ctx}/admin/students" title="Học viên">
			    <i class="bi bi-people"></i><span class="menu-text">Học viên</span>
			  </a>
			</li>
			
			<li>
			  <a class="menu-item ${fn:endsWith(pageContext.request.requestURI, '/admin/revenue') ? 'is-active' : ''}"
			     href="${ctx}/admin/revenue" title="Doanh thu">
			    <i class="bi bi-cash-coin"></i><span class="menu-text">Doanh thu</span>
			  </a>
			</li>

        </c:otherwise>
      </c:choose>
    </ul>

    <c:if test="${not empty menuAccount}">
      <ul class="menu">
        <c:forEach var="it" items="${menuAccount}">
          <li>
            <a class="menu-item ${fn:endsWith(pageContext.request.requestURI, it.href) ? 'is-active' : ''}"
               href="${ctx}${it.href}" title="${it.label}">
              <i class="bi ${it.icon}"></i>
              <span class="menu-text">${it.label}</span>
            </a>
          </li>
        </c:forEach>
      </ul>
    </c:if>
  </nav>

  <div class="sidebar-footer">
    <div class="help" title="Trợ giúp">
      <img src="${ctx}/images/help-folder.png" alt="Help"/>
      <div class="help-text">
        <strong>Need Help?</strong>
        <small class="text-muted d-block">Xem tài liệu hướng dẫn</small>
      </div>
    </div>
  </div>
</aside>
