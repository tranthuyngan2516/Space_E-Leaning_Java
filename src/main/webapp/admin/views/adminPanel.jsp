<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<div class="page">
  <div class="shell">

    <header class="hero">
      <div class="hero-row">
        <h1 class="title">
          <i class="bi bi-speedometer2 me-2"></i>Bảng tổng quan
        </h1>
        <div class="actions">
          <a href="${ctx}/admin/panel" class="btn btn-solid text text-dark text-decoration-none">
            <i class="bi bi-arrow-clockwise me-1"></i>Làm mới
          </a>
        </div>
      </div>

      <div class="kpis">
        <div class="kpi">
          <div class="kpi-label">Tổng khoá học</div>
          <div class="kpi-value"><fmt:formatNumber value="${totalCoursesCount}"/></div>
        </div>
        <div class="kpi">
          <div class="kpi-label">Tổng tài khoản</div>
          <div class="kpi-value"><fmt:formatNumber value="${totalUsersCount}"/></div>
        </div>
        <div class="kpi">
          <div class="kpi-label">Tỉ lệ trả phí</div>
          <div class="kpi-value">
            <fmt:formatNumber value="${paidRate}" maxFractionDigits="0"/>%
          </div>
        </div>
      </div>

      <nav class="tabs">
        <a href="${ctx}/admin/panel?tab=courses" class="tab ${currentTab == 'courses' ? 'active' : ''} text-decoration-none">
          <i class="bi bi-journal-code me-1"></i>Khoá học
        </a>
        <a href="${ctx}/admin/panel?tab=users" class="tab ${currentTab == 'users' ? 'active' : ''} text-decoration-none">
          <i class="bi bi-people me-1"></i>Tài khoản
        </a>
      </nav>
    </header>

    <main class="body">
      
      <c:if test="${currentTab == 'courses'}">
        <section class="section">
          <form action="${ctx}/admin/panel" method="get" class="sec-head">
            <input type="hidden" name="tab" value="courses">
            
            <div class="sec-title">
              Quản lý khoá học
              <small class="muted">(<c:out value="${fn:length(courses)}"/> kết quả)</small>
            </div>
            
            <div class="tools">
              <div class="pills">
                <button type="submit" name="fType" value="" class="pill ${empty fType ? 'on' : ''}">Tất cả</button>
                <button type="submit" name="fType" value="FREE" class="pill ${fType == 'FREE' ? 'on' : ''}">Miễn phí</button>
                <button type="submit" name="fType" value="PAID" class="pill ${fType == 'PAID' ? 'on' : ''}">Trả phí</button>
              </div>

              <div class="pills">
                <button type="submit" name="fStatus" value="" class="pill ${empty fStatus ? 'on' : ''}">Mọi trạng thái</button>
                <button type="submit" name="fStatus" value="AVAILABLE" class="pill ${fStatus == 'AVAILABLE' ? 'on' : ''}">Còn bán</button>
                <button type="submit" name="fStatus" value="DISCONTINUED" class="pill ${fStatus == 'DISCONTINUED' ? 'on' : ''}">Ngừng bán</button>
              </div>

              <div class="search">
                <i class="bi bi-search"></i>
                <input type="search" name="fSearch" value="${fn:escapeXml(fSearch)}" placeholder="Tìm khoá học…" onchange="this.form.submit()"/>
              </div>
              
              <a href="${ctx}/admin/panel?tab=courses" class="btn btn-outline text-decoration-none" title="Reset bộ lọc">
                <i class="bi bi-arrow-repeat"></i>
              </a>
            </div>
          </form>

          <div class="sec-body">
            <div class="table-wrap">
              <table class="table">
                <thead>
                  <tr>
                    <th style="width: 76px">ID</th>
                    <th style="min-width: 220px">Tiêu đề</th>
                    <th>Danh mục</th>
                    <th>Loại</th>
                    <th>Trạng thái</th>
                    <th>Hình thức</th>
                    <th>Ngôn ngữ</th>
                    <th class="text-end" style="width: 120px">Giá</th>
                    <th class="text-end">Hành động</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="c" items="${courses}">
                    <tr>
                      <td><span class="id text text-light">${c.id}</span></td>
                      <td>
                        <div class="text-strong text-ellip" title="${fn:escapeXml(c.title)}">${fn:escapeXml(c.title)}</div>
                        <div class="text-dim text-ellip">
                            <i class="bi bi-tag"></i> <span class="ms-1">${fn:escapeXml(c.category)}</span>
                        </div>
                      </td>
                      <td>${fn:escapeXml(c.category)}</td>
                      <td>
                        <span class="chip ${c.type == 'PAID' ? 'chip-paid' : 'chip-free'}">
                          <i class="bi ${c.type == 'PAID' ? 'bi-cash-coin' : 'bi-gift'}"></i>
                          <span class="ms-1">${c.type}</span>
                        </span>
                      </td>
                      <td>
                        <span class="chip ${c.status == 'DISCONTINUED' ? 'chip-off' : 'chip-on'}">
                          <i class="bi ${c.status == 'DISCONTINUED' ? 'bi-slash-circle' : 'bi-check2-circle'}"></i>
                          <span class="ms-1">${c.status == 'DISCONTINUED' ? 'Ngừng bán' : 'Còn bán'}</span>
                        </span>
                      </td>
                      <td class="text-capitalize">${c.mode}</td>
                      <td class="text-uppercase">${c.language}</td>
                      <td class="text-end">
                        <c:choose>
                          <c:when test="${c.type == 'FREE' || c.price == 0}"><span class="muted">0đ</span></c:when>
                          <c:otherwise><fmt:formatNumber value="${c.price}" pattern="#,###"/>đ</c:otherwise>
                        </c:choose>
                      </td>
                      <td class="text-end">
                        <a href="${ctx}/admin/edit-course?id=${c.id}" class="icon" title="Sửa"><i class="bi bi-pencil-square"></i></a>
                      </td>
                    </tr>
                  </c:forEach>
                  <c:if test="${empty courses}">
                    <tr><td colspan="9" class="empty">Không tìm thấy khoá học nào.</td></tr>
                  </c:if>
                </tbody>
              </table>
            </div>
          </div>
        </section>
      </c:if>

      <c:if test="${currentTab == 'users'}">
        <section class="section">
          <form action="${ctx}/admin/panel" method="get" class="sec-head">
            <input type="hidden" name="tab" value="users">
            
            <div class="sec-title">
              Danh sách tài khoản
              <small class="muted">(<c:out value="${fn:length(users)}"/> kết quả)</small>
            </div>
            
            <div class="tools">
              <select name="fRole" class="select" onchange="this.form.submit()">
                <option value="">Tất cả vai trò</option>
                <option value="student" ${fRole == 'student' ? 'selected' : ''}>Học viên</option>
                <option value="admin" ${fRole == 'admin' ? 'selected' : ''}>Quản trị</option>
              </select>
              
              <a href="${ctx}/admin/panel?tab=users" class="btn btn-outline text-decoration-none" title="Reset bộ lọc">
                <i class="bi bi-arrow-repeat"></i>
              </a>
            </div>
          </form>

          <div class="sec-body">
            <ul class="user-list">
              <c:forEach var="u" items="${users}">
                <li class="user-item">
                  <div class="user-left">
                    <div class="avatar">
                        <c:choose>
                            <c:when test="${not empty u.avatar}"><img src="${ctx}${u.avatar}" style="width:100%;height:100%;object-fit:cover;border-radius:50%"></c:when>
                            <c:otherwise><i class="bi bi-person"></i></c:otherwise>
                        </c:choose>
                    </div>
                    <div class="user-text">
                      <div class="line-1">
                        <span class="name text-ellip" title="${fn:escapeXml(u.username)}">${fn:escapeXml(u.username)}</span>
                        <span class="role ${u.role == 'admin' ? 'role-admin' : 'role-student'}">
                          ${u.role == 'admin' ? 'Quản trị' : 'Học viên'}
                        </span>
                      </div>
                      <div class="email text-ellip" title="${fn:escapeXml(u.email)}">${fn:escapeXml(u.email)}</div>
                    </div>
                  </div>
                  <div class="user-actions">
                    <button type="button" class="icon" onclick="alert('User ID: ${u.id}')"><i class="bi bi-person-badge"></i></button>
                    <button type="button" class="icon"><i class="bi bi-chat-dots"></i></button>
                  </div>
                </li>
              </c:forEach>
              <c:if test="${empty users}">
                <li class="empty">Không tìm thấy người dùng nào.</li>
              </c:if>
            </ul>
          </div>
        </section>
      </c:if>
      
    </main>

    <footer class="foot">
      <span>Dữ liệu được cập nhật mới nhất.</span>
    </footer>

  </div>
</div>