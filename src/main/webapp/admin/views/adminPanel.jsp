<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core"  prefix="c"  %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"   prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"  %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<c:set var="courses" value="${requestScope.courses}" />
<c:set var="users"   value="${requestScope.users}" />
<c:set var="coursesError" value="${requestScope.coursesError}" />
<c:set var="usersError"   value="${requestScope.usersError}" />

<c:set var="paidCourseCount" value="0" />
<c:forEach var="c" items="${courses}">
  <c:if test="${c.type == 'PAID'}">
    <c:set var="paidCourseCount" value="${paidCourseCount + 1}" />
  </c:if>
</c:forEach>

<c:set var="totalCourses" value="${fn:length(courses)}" />
<c:set var="paidRate" value="${totalCourses == 0 ? 0 : (paidCourseCount * 100.0) / totalCourses}" />

<div class="page">
  <div class="shell">

    <header class="hero">
      <div class="hero-row">
        <h1 class="title">
          <i class="bi bi-speedometer2 me-2"></i>Bảng tổng quan
        </h1>
        <div class="actions">
          <button type="button" class="btn btn-solid text text-dark" onclick="window.location.reload();">
            <i class="bi bi-arrow-clockwise me-1"></i>Làm mới
          </button>
          <button type="button" class="btn btn-ghost" onclick="alert('Hướng dẫn sử dụng...');">
            <i class="bi bi-journal-text me-1"></i>Hướng dẫn
          </button>
        </div>
      </div>

      <div class="kpis">
        <div class="kpi">
          <div class="kpi-label">Khoá học</div>
          <div class="kpi-value"><c:out value="${fn:length(courses)}"/></div>
        </div>
        <div class="kpi">
          <div class="kpi-label">Tài khoản</div>
          <div class="kpi-value"><c:out value="${fn:length(users)}"/></div>
        </div>
        <div class="kpi">
          <div class="kpi-label">Tỉ lệ trả phí</div>
          <div class="kpi-value"><fmt:formatNumber value="${paidRate}" maxFractionDigits="0"/>%</div>
        </div>
      </div>

      <nav class="tabs">
        <button type="button" class="tab active" data-tab="courses">
          <i class="bi bi-journal-code me-1"></i>Khoá học
        </button>
        <button type="button" class="tab" data-tab="users">
          <i class="bi bi-people me-1"></i>Tài khoản
        </button>
      </nav>
    </header>

    <main class="body">
      <section id="coursesTab" class="section">
        <div class="sec-head">
          <div class="sec-title">
            Quản lý khoá học
            <small class="muted">(<c:out value="${fn:length(courses)}"/> khoá)</small>
          </div>
          <div class="tools">
            <div class="pills" id="courseTypePills">
              <button type="button" class="pill on" data-filter-type="">Tất cả</button>
              <button type="button" class="pill" data-filter-type="FREE">Miễn phí</button>
              <button type="button" class="pill" data-filter-type="PAID">Trả phí</button>
            </div>
            <div class="pills" id="courseStatusPills">
              <button type="button" class="pill on" data-filter-status="">Mọi trạng thái</button>
              <button type="button" class="pill" data-filter-status="AVAILABLE">Còn bán</button>
              <button type="button" class="pill" data-filter-status="DISCONTINUED">Ngừng bán</button>
            </div>
            <div class="search">
              <i class="bi bi-search"></i>
              <input id="courseSearch" type="search" placeholder="Tìm khoá học…"/>
            </div>
            <button type="button" class="btn btn-outline" onclick="window.location.reload();" title="Làm mới khoá học">
              <i class="bi bi-arrow-repeat"></i>
            </button>
          </div>
        </div>

        <div class="sec-body">
          <c:if test="${not empty coursesError}">
            <div class="alert alert-danger">${coursesError}</div>
          </c:if>

          <div class="table-wrap">
            <table class="table" id="coursesTable">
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
                </tr>
              </thead>
              <tbody>
                <c:forEach var="c" items="${courses}">
                  <tr class="course-row"
                      data-title="${c.title}"
                      data-category="${not empty c.category ? c.category : 'Other'}"
                      data-type="${c.type}"
                      data-status="${not empty c.status ? c.status : 'AVAILABLE'}"
                      data-mode="${c.mode}"
                      data-language="${c.language}">
                    <td><span class="id text text-light">${c.id}</span></td>
                    <td>
                      <div class="text-strong text-ellip" title="${c.title}">${c.title}</div>
                      <div class="text-dim text-ellip" title="${not empty c.category ? c.category : 'Other'}">
                        <i class="bi bi-tag"></i><span class="ms-1">${not empty c.category ? c.category : 'Other'}</span>
                      </div>
                    </td>
                    <td class="text-capitalize">${not empty c.category ? c.category : 'Other'}</td>
                    <td>
                      <span class="chip ${c.type == 'PAID' ? 'chip-paid' : 'chip-free'}">
                        <i class="bi ${c.type == 'PAID' ? 'bi-cash-coin' : 'bi-gift'}"></i>
                        <span class="ms-1">${not empty c.type ? c.type : '—'}</span>
                      </span>
                    </td>
                    <td>
                      <c:set var="statusValue" value="${not empty c.status ? c.status : 'AVAILABLE'}"/>
                      <span class="chip ${statusValue == 'DISCONTINUED' ? 'chip-off' : 'chip-on'}">
                        <i class="bi ${statusValue == 'DISCONTINUED' ? 'bi-slash-circle' : 'bi-check2-circle'}"></i>
                        <span class="ms-1">${statusValue == 'DISCONTINUED' ? 'Ngừng bán' : 'Còn bán'}</span>
                      </span>
                    </td>
                    <td class="text-capitalize">${not empty c.mode ? c.mode : '—'}</td>
                    <td class="text-uppercase">${not empty c.language ? c.language : '—'}</td>

                    <td class="text-end">
                      <c:choose>
                        <c:when test="${c.type == 'FREE' || c.price == 0}">
                          <span class="muted">0đ</span>
                        </c:when>
                        <c:otherwise>
                          <fmt:formatNumber value="${c.price}" pattern="#,###"/>đ
                        </c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                </c:forEach>

                <tr id="noCoursesFound" class="d-none">
                  <td colspan="8" class="empty">Không có khoá học phù hợp</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </section>

      <section id="usersTab" class="section d-none">
        <div class="sec-head">
          <div class="sec-title">
            Danh sách tài khoản
            <small class="muted">(<c:out value="${fn:length(users)}"/> người dùng)</small>
          </div>
          <div class="tools">
            <select id="roleFilter" class="select">
              <option value="">Tất cả vai trò</option>
              <option value="student">Học viên</option>
              <option value="admin">Quản trị</option>
            </select>
            <button type="button" class="btn btn-outline" onclick="window.location.reload();" title="Làm mới người dùng">
              <i class="bi bi-arrow-repeat"></i>
            </button>
          </div>
        </div>

        <div class="sec-body">
          <c:if test="${not empty usersError}">
            <div class="alert alert-danger">${usersError}</div>
          </c:if>

          <ul class="user-list" id="usersList">
            <c:forEach var="u" items="${users}">
              <li class="user-item" data-role="${u.role}">
                <div class="user-left">
                  <div class="avatar"><i class="bi bi-person"></i></div>
                  <div class="user-text">
                    <div class="line-1">
                      <span class="name text-ellip" title="${u.username}">
                        ${u.username}
                      </span>
                      <span class="role ${u.role == 'admin' ? 'role-admin' : 'role-student'}">
                        ${u.role == 'admin' ? 'Quản trị' : 'Học viên'}
                      </span>
                    </div>
                    <div class="email text-ellip" title="${not empty u.email ? u.email : 'no-email'}">
                      ${not empty u.email ? u.email : 'no-email'}
                    </div>
                  </div>
                </div>
                <div class="user-actions">
                  <button type="button" class="icon" title="Xem hồ sơ" onclick="alert('Xem hồ sơ user ID: ${u.id}')">
                    <i class="bi bi-person-badge"></i>
                  </button>
                  <button type="button" class="icon" title="Nhắn tin" onclick="alert('Nhắn tin user ID: ${u.id}')">
                    <i class="bi bi-chat-dots"></i>
                  </button>
                </div>
              </li>
            </c:forEach>

            <li id="noUsersFound" class="empty d-none">
              Không có người dùng phù hợp
            </li>
          </ul>
        </div>
      </section>
    </main>

    <footer class="foot">
      <span>Tổng khoá: <b><c:out value="${fn:length(courses)}"/></b></span>
      <span>Tổng người dùng: <b><c:out value="${fn:length(users)}"/></b></span>
    </footer>

  </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', () => {
  const tabs = document.querySelectorAll('.tabs .tab');
  const coursesTab = document.getElementById('coursesTab');
  const usersTab = document.getElementById('usersTab');
  const coursesTableBody = document.getElementById('coursesTable')?.querySelector('tbody');
  const courseRows = coursesTableBody?.querySelectorAll('.course-row');
  const noCoursesFoundRow = document.getElementById('noCoursesFound');
  const courseTypePills = document.getElementById('courseTypePills')?.querySelectorAll('.pill');
  const courseStatusPills = document.getElementById('courseStatusPills')?.querySelectorAll('.pill');
  const courseSearchInput = document.getElementById('courseSearch');

  const usersList = document.getElementById('usersList');
  const userItems = usersList?.querySelectorAll('.user-item');
  const noUsersFoundLi = document.getElementById('noUsersFound');
  const roleFilterSelect = document.getElementById('roleFilter');

  let currentCourseTypeFilter = '';
  let currentCourseStatusFilter = '';
  let currentCourseSearch = '';
  let currentUserRoleFilter = '';

  const normalizeText = (str = '') =>
    str.toLowerCase().trim().normalize('NFD').replace(/[\u0300-\u036f]/g, '');

  tabs.forEach(tab => {
    tab.addEventListener('click', () => {
      const targetTab = tab.getAttribute('data-tab');
      tabs.forEach(t => t.classList.remove('active'));
      tab.classList.add('active');
      if (targetTab === 'courses') {
        coursesTab?.classList.remove('d-none');
        usersTab?.classList.add('d-none');
      } else if (targetTab === 'users') {
        coursesTab?.classList.add('d-none');
        usersTab?.classList.remove('d-none');
      }
    });
  });

  function filterCourses() {
    if (!courseRows || !noCoursesFoundRow) return;
    let visibleCount = 0;
    const searchVal = normalizeText(currentCourseSearch);

    courseRows.forEach(row => {
      const type = row.dataset.type || '';
      const status = row.dataset.status || 'AVAILABLE';
      const title = normalizeText(row.dataset.title);
      const category = normalizeText(row.dataset.category);

      const typeMatch = !currentCourseTypeFilter || type === currentCourseTypeFilter;
      const statusMatch = !currentCourseStatusFilter || status === currentCourseStatusFilter;
      const searchMatch = !searchVal || title.includes(searchVal) || category.includes(searchVal);

      if (typeMatch && statusMatch && searchMatch) {
        row.classList.remove('d-none');
        visibleCount++;
      } else {
        row.classList.add('d-none');
      }
    });
    noCoursesFoundRow.classList.toggle('d-none', visibleCount > 0);
  }

  courseTypePills?.forEach(pill => {
    pill.addEventListener('click', () => {
      courseTypePills.forEach(p => p.classList.remove('on'));
      pill.classList.add('on');
      currentCourseTypeFilter = pill.getAttribute('data-filter-type') || '';
      filterCourses();
    });
  });

  courseStatusPills?.forEach(pill => {
    pill.addEventListener('click', () => {
      courseStatusPills.forEach(p => p.classList.remove('on'));
      pill.classList.add('on');
      currentCourseStatusFilter = pill.getAttribute('data-filter-status') || '';
      filterCourses();
    });
  });

  courseSearchInput?.addEventListener('input', () => {
    currentCourseSearch = courseSearchInput.value;
    filterCourses();
  });

  function filterUsers() {
    if (!userItems || !noUsersFoundLi) return;
    let visibleCount = 0;
    const roleVal = currentUserRoleFilter;

    userItems.forEach(item => {
      const role = item.dataset.role || '';
      const roleMatch = !roleVal || role === roleVal;

      if (roleMatch) {
        item.classList.remove('d-none');
        visibleCount++;
      } else {
        item.classList.add('d-none');
      }
    });
    noUsersFoundLi.classList.toggle('d-none', visibleCount > 0);
  }

  roleFilterSelect?.addEventListener('change', () => {
    currentUserRoleFilter = roleFilterSelect.value;
    filterUsers();
  });

  filterCourses();
  filterUsers();
});
</script>