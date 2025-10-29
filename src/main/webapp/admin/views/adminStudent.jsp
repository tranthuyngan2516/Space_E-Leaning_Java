<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="students" value="${requestScope.students}" />
<c:set var="error" value="${requestScope.error}" />
<c:set var="initialStudentCount" value="${not empty students ? fn:length(students) : 0}" />

<c:set var="selectedStudent" value="${requestScope.selectedStudent}" />
<c:set var="enrollments" value="${requestScope.enrollments}" />
<c:set var="comments" value="${requestScope.comments}" />
<c:set var="panelError" value="${requestScope.panelError}" />

<style>
.page {
  min-height: 100vh;
  background: #eef5f1;
  padding: 20px;
  display: grid;
  place-items: start center;
}
.shell {
  width: min(1100px, 96vw);
  background: #fff;
  border: 1px solid #e5e7eb;
  border-radius: 18px;
  box-shadow: 0 14px 36px rgba(0, 0, 0, 0.06);
  overflow: hidden;
}

/* HEADER */
.hero {
  background: #d5eadc;
  padding: 14px;
  border-bottom: 1px solid #e5e7eb;
}
.hero-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
}
.title {
  margin: 0;
  font-weight: 800;
  color: #145a3a;
  font-size: 22px;
  display: flex;
  align-items: center;
}

.body {
  padding: 14px;
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.actions {
  display: flex;
  gap: 8px;
}
.btn {
  border-radius: 10px;
  padding: 8px 12px;
  font-weight: 700;
  cursor: pointer;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border: 1px solid transparent;
  transition: all 0.2s;
  font-size: 14px;
}
.btn-solid {
  background: #22c55e;
  color: #fff;
}
.btn-solid:hover {
  background: #16a34a;
  color: #fff;
}
.btn-outline {
  background: #fff;
  border: 1px solid #e5e7eb;
  color: #374151;
}
.btn-outline:hover {
  background: #f9fafb;
  border-color: #d1d5db;
}
.btn-outline-primary {
  background: #fff;
  border: 1px solid #3b82f6;
  color: #3b82f6;
}
.btn-outline-primary:hover {
  background: #3b82f6;
  color: #fff;
}
.btn-outline-secondary {
  background: #fff;
  border: 1px solid #6b7280;
  color: #6b7280;
}
.btn-outline-secondary:hover {
  background: #6b7280;
  color: #fff;
}
.btn-outline-danger {
  background: #fff;
  border: 1px solid #dc2626;
  color: #dc2626;
}
.btn-outline-danger:hover {
  background: #dc2626;
  color: #fff;
}
.btn-sm {
  padding: 6px 10px;
  font-size: 12px;
}
.btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.card {
  border: 1px solid #e5e7eb;
  border-radius: 14px;
  overflow: hidden;
  background: #fff;
  display: flex;
  flex-direction: column;
}
.card-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  padding: 10px 12px;
  border-bottom: 1px solid #f1f5f9;
}
.card-title {
  font-weight: 800;
  color: #0f5132;
  font-size: 16px;
  display: flex;
  align-items: center;
}
.card-body {
  padding: 12px;
}
.card-foot {
  padding: 10px 12px;
  border-top: 1px solid #f1f5f9;
  font-size: 12px;
}

.search {
  position: relative;
  min-width: 220px;
  border: 1px solid #e5e7eb;
  border-radius: 999px;
  padding: 6px 10px 6px 30px;
  background: #fff;
}
.search.sm {
  min-width: 200px;
}
.search i {
  position: absolute;
  left: 10px;
  top: 50%;
  transform: translateY(-50%);
  color: #94a3b8;
  font-size: 14px;
}
.search input {
  width: 100%;
  border: none;
  outline: none;
  background: transparent;
  font-size: 14px;
  color: #374151;
}
.search input::placeholder {
  color: #9ca3af;
}

.table-responsive {
  overflow-x: auto;
}
.table {
  margin-bottom: 0;
  border-collapse: separate;
  border-spacing: 0;
}
.table > :not(caption) > * > * {
  padding: 0.7rem 0.875rem;
  border-bottom: 1px solid #e5e7eb;
}
.table thead th {
  background: #f8fafc;
  font-weight: 700;
  color: #374151;
  font-size: 13px;
  border-bottom: 2px solid #e5e7eb;
}
.table tbody tr {
  transition: background-color 0.15s;
}
.table tbody tr:hover {
  background: #f9fafb;
}
.row-active {
  background: #f6fef8 !important;
}

.badge {
  font-size: 11px;
  font-weight: 700;
  padding: 4px 8px;
  border-radius: 6px;
}
.text-bg-success {
  background: #dcfce7 !important;
  color: #166534 !important;
}

.alert {
  border-radius: 10px;
  border: 1px solid;
  font-size: 14px;
}
.alert-warning {
  background: #fef3cd;
  border-color: #fed7aa;
  color: #92400e;
}
.alert-danger {
  background: #fecaca;
  border-color: #fca5a5;
  color: #991b1b;
}

.placeholder {
  text-align: center;
  color: #6b7280;
  padding: 28px 0;
  font-size: 14px;
}
.empty {
  text-align: center;
  color: #6b7280;
  padding: 10px 0;
  font-size: 14px;
}

.summary {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 10px;
  margin-bottom: 8px;
}
.summary .item {
  background: #f8fafc;
  border: 1px solid #eef2f7;
  border-radius: 10px;
  padding: 10px;
}
.summary .label {
  color: #6b7280;
  font-weight: 700;
  font-size: 0.9rem;
  margin-bottom: 4px;
}
.summary .value {
  color: #111827;
  font-weight: 800;
  font-size: 1.1rem;
}

.block {
  margin-top: 12px;
}
.block-title {
  font-weight: 800;
  color: #0f5132;
  margin-bottom: 8px;
  font-size: 15px;
  display: flex;
  align-items: center;
}

.list {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-direction: column;
  gap: 8px;
}
.list-item {
  display: flex;
  gap: 10px;
  align-items: flex-start;
  justify-content: space-between;
  border: 1px solid #eef2f7;
  border-radius: 10px;
  padding: 10px;
  transition: border-color 0.15s;
}
.list-item:hover {
  border-color: #d1d5db;
}
.list-courses .list-item {
  align-items: center;
}
.list-comments .list-item {
  align-items: flex-start;
}

.cmt-left {
  flex: 1;
  min-width: 0;
}
.cmt-actions {
  flex-shrink: 0;
}
.link {
  color: #2563eb;
  font-weight: 700;
  text-decoration: none;
  font-size: 14px;
}
.link:hover {
  text-decoration: underline;
}

.text-truncate {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}
.fw-semibold { font-weight: 600; }
.text-muted { color: #6b7280 !important; }
.text-success { color: #16a34a !important; }
.text-info { color: #2563eb !important; }
.d-none { display: none !important; }
.d-flex { display: flex !important; }
.d-block { display: block !important; }
.align-middle { vertical-align: middle !important; }
.justify-content-between { justify-content: space-between !important; }
.align-items-center { align-items: center !important; }
.w-100 { width: 100% !important; }
.me-1 { margin-right: 0.25rem !important; }
.me-2 { margin-right: 0.5rem !important; }
.ms-1 { margin-left: 0.25rem !important; }
.mb-0 { margin-bottom: 0 !important; }
.mb-3 { margin-bottom: 1rem !important; }
.mt-1 { margin-top: 0.25rem !important; }
.m-3 { margin: 1rem !important; }
.p-0 { padding: 0 !important; }
.py-5 { padding-top: 3rem !important; padding-bottom: 3rem !important; }

.sk-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}
.sk-line {
  height: 16px;
  border-radius: 8px;
  background: linear-gradient(90deg, #f3f4f6 25%, #e5e7eb 37%, #f3f4f6 63%);
  background-size: 400% 100%;
  animation: shimmer 1.2s infinite linear;
}
@keyframes shimmer {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}

/* SPINNER */
.spinner-border {
  width: 1rem;
  height: 1rem;
  border: 0.15em solid currentColor;
  border-right-color: transparent;
}
.spinner-border-sm {
  width: 0.8rem;
  height: 0.8rem;
}

.form-delete-comment {
  margin: 0;
}

@media (max-width: 991.98px) {
  .summary {
    grid-template-columns: 1fr;
  }
  .hero-row {
    flex-direction: column;
    align-items: flex-start;
  }
  .actions {
    width: 100%;
    justify-content: flex-end;
  }
}

@media (max-width: 767.98px) {
  .page {
    padding: 10px;
  }
  .shell {
    width: 100%;
    border-radius: 12px;
  }
  .card-head {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }
  .tools {
    width: 100%;
  }
  .search {
    min-width: 100%;
  }
  .list-item {
    flex-direction: column;
    align-items: flex-start;
  }
  .cmt-actions {
    align-self: flex-end;
  }
}
</style>

<div class="page">
  <div class="shell">
    <header class="hero">
      <div class="hero-row">
        <h1 class="title">
          <i class="bi bi-people me-2"></i>Quản lý học viên
        </h1>
        <div class="actions">
          <button class="btn btn-solid" id="reloadBtn" onclick="window.location.href='${ctx}/admin/students';">
            <i id="reloadIcon" class="bi bi-arrow-repeat me-1"></i>Reload
          </button>
        </div>
      </div>
    </header>

    <main class="body">
      <section class="card">
        <div class="card-head">
        <div class="card-title">
    Học viên
    <small class="text-muted ms-1" id="studentCountInfo">(<span id="visibleStudentCount">${initialStudentCount}</span> / <span id="totalStudentCount">${initialStudentCount}</span>)</small>
</div>
          <div class="tools">
            <div class="search">
              <i class="bi bi-search"></i>
              <input id="studentSearch" type="search" placeholder="Tìm theo tên, username hoặc email…"/>
            </div>
          </div>
        </div>

        <div class="card-body p-0">
          <c:if test="${not empty error}">
            <div id="usersError" class="alert alert-warning m-3">${error}</div>
          </c:if>
          <div id="jsError" class="alert alert-danger m-3 d-none"></div>

          <c:choose>
            <c:when test="${empty students and empty error}">
              <div id="noUsersInitially" class="text-center text-muted py-5">Không có học viên nào.</div>
            </c:when>
            <c:otherwise>
              <div id="usersTable" class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                  <thead class="table-light">
                    <tr>
                      <th style="width: 56px">#</th>
                      <th>Tên (Username)</th>
                      <th>Email</th>
                      <th class="text-center">Khoá đã mua</th>
                      <th class="text-end" style="width: 120px">Hồ sơ</th>
                    </tr>
                  </thead>
                  <tbody id="usersTableBody">
                    <c:forEach var="student" items="${students}" varStatus="loop">
                      <c:set var="displayName" value="${student.username}" />
                      <c:set var="displayEmail" value="${not empty student.email ? student.email : '—'}" />
                      
                      <tr class="student-row ${student.id == selectedStudent.id ? 'row-active' : ''}" style="cursor: pointer;"
                          data-id="${student.id}"
                          data-name="${fn:escapeXml(displayName)}"
                          data-username="${fn:escapeXml(student.username)}"
                          data-email="${fn:escapeXml(displayEmail)}"
                          data-created-at="${student.createdAt}"
                          data-enroll-count="${student.enrollCount}">
                        <td class="text-muted">${loop.count}</td>
                        <td class="fw-semibold"><c:out value="${displayName}"/></td>
                        <td class="text-muted"><c:out value="${displayEmail}"/></td>
                        <td class="text-center">
						    <span class="badge text-bg-success" style="background-color: green !important; color: white !important;" id="enrollCount-${student.id}">${student.enrollCount}</span>
						</td>
                        <td class="text-end">
                          <a href="${ctx}/admin/students?userId=${student.id}" class="btn btn-outline-primary btn-sm btn-view-profile">
                            <i class="bi bi-person-badge me-1"></i>Xem hồ sơ
                          </a>
                        </td>
                      </tr>
                    </c:forEach>
                    <tr id="noStudentsFoundRow" class="d-none">
                      <td colspan="5" class="text-center text-muted py-5">Không có học viên phù hợp.</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </c:otherwise>
          </c:choose>
        </div>

        <div class="card-foot small text-muted d-flex justify-content-between">
          <span id="totalStudents">Tổng: ${initialStudentCount}</span>
          <span id="displayedStudentCount">Hiển thị: ${initialStudentCount}</span>
        </div>
      </section>

      <section class="card" data-panel="profile">
        <div class="card-head">
          <div class="card-title">
            Hồ sơ học viên
            <c:if test="${not empty selectedStudent}">
              <small id="selectedStudentId" class="text-muted ms-1">#${selectedStudent.id}</small>
            </c:if>
          </div>
          <div class="tools">
            <button class="btn btn-outline" id="reloadProfileBtn" title="Làm mới hồ sơ"
                    onclick="window.location.href='${ctx}/admin/students?userId=${selectedStudent.id}'" ${empty selectedStudent ? 'disabled' : ''}>
              <i class="bi bi-arrow-repeat" id="profileReloadIcon"></i>
            </button>
          </div>
        </div>
        <div class="card-body">
          <c:choose>
            <c:when test="${empty selectedStudent}">
              <div id="profilePlaceholder" class="placeholder">
                <i class="bi bi-person-lines-fill display-6 text-muted d-block mb-2"></i>
                Chọn một học viên ở danh sách phía trên để xem hồ sơ chi tiết.
              </div>
            </c:when>
            <c:otherwise>
              <div id="profileContent">
                <c:if test="${not empty panelError}">
                  <div id="profileError" class="alert alert-warning mb-3">${panelError}</div>
                </c:if>
                
                <div class="summary">
                  <div class="item"><div class="label">Username</div><div class="value" id="profileName"><c:out value="${selectedStudent.username}"/></div></div>
                  <div class="item"><div class="label">Email</div><div class="value" id="profileEmail"><c:out value="${not empty selectedStudent.email ? selectedStudent.email : '—'}"/></div></div>
                  <div class="item">
                    <div class="label">Ngày tham gia</div>
                    <div class="value" id="profileJoinedAt">
                      <c:if test="${not empty selectedStudent.createdAt and selectedStudent.createdAt > 0}">
                        <jsp:useBean id="joinDate" class="java.util.Date"/>
                        <c:set target="${joinDate}" property="time" value="${selectedStudent.createdAt}"/>
                        <fmt:formatDate value="${joinDate}" pattern="dd/MM/yyyy HH:mm"/>
                      </c:if>
                      <c:if test="${empty selectedStudent.createdAt or selectedStudent.createdAt == 0}">—</c:if>
                    </div>
                  </div>
                  <div class="item"><div class="label">Khoá đã mua</div><div class="value" id="profileEnrollCount">${selectedStudent.enrollCount}</div></div>
                </div>

                <div class="block">
                  <div class="block-title"><i class="bi bi-bag-check me-1"></i>Khoá đã mua</div>
                  <c:choose>
                    <c:when test="${empty enrollments}">
                      <div id="noEnrollments" class="empty">Chưa mua khoá nào.</div>
                    </c:when>
                    <c:otherwise>
                      <ul id="enrollmentsList" class="list list-courses">
                        <c:forEach var="enroll" items="${enrollments}">
                          <c:set var="c" value="${enroll.course}"/>
                          <li class="list-item">
                            <div class="w-100">
                              <div class="fw-semibold text-truncate" title="${c.title}"><c:out value="${c.title}"/></div>
                              <div class="text-muted small">
                                ${not empty c.language ? fn:toUpperCase(c.language) : '—'} ·
                                <span class="${c.type == 'PAID' ? 'text-success' : 'text-info'}">${not empty c.type ? c.type : '—'}</span>
                              </div>
                            </div>
                            <a class="btn btn-sm btn-outline-secondary" href="${ctx}/course-details?id=${c.id}">Xem khoá</a>
                          </li>
                        </c:forEach>
                      </ul>
                    </c:otherwise>
                  </c:choose>
                </div>

                <div class="block">
                  <div class="block-title d-flex align-items-center justify-content-between">
                    <div><i class="bi bi-chat-dots me-1"></i>Bình luận <small id="commentCount" class="text-muted">(${fn:length(comments)})</small></div>
                    <div class="search sm">
                      <i class="bi bi-search"></i>
                      <input id="commentSearch" type="search" placeholder="Tìm nội dung…"/>
                    </div>
                  </div>
                  <c:choose>
                    <c:when test="${empty comments}">
                      <div id="noComments" class="empty">Chưa có bình luận.</div>
                    </c:when>
                    <c:otherwise>
                      <ul id="commentsList" class="list list-comments">
                        <c:forEach var="comment" items="${comments}">
                          <li class="list-item">
                            <div class="cmt-left">
                              <a class="link" href="${ctx}/course-details?id=${comment.courseId}">
                                <c:out value="${not empty comment.courseTitle ? comment.courseTitle : 'Khoá #'.concat(comment.courseId)}"/>
                              </a>
                              <small class="text-muted"> • <span data-timestamp="${comment.createdAt}"></span></small>
                              <div class="mt-1"><c:out value="${comment.text}"/></div>
                            </div>
                            <div class="cmt-actions">
                              <form action="${ctx}/api/admin/comments/delete" method="POST" class="form-delete-comment">
                                <input type="hidden" name="commentId" value="${comment.id}"/>
                                <input type="hidden" name="redirectUrl" value="${ctx}/admin/students?userId=${selectedStudent.id}"/>
                                <button type="submit" class="btn btn-sm btn-outline-danger btn-delete-comment" data-comment-id="${comment.id}">
                                  <i class="bi bi-trash me-1"></i>Xoá
                                </button>
                              </form>
                            </div>
                          </li>
                        </c:forEach>
                      </ul>
                    </c:otherwise>
                  </c:choose>
                </div>
              </div>
            </c:otherwise>
          </c:choose>
        </div>
      </section>
    </main>
  </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    try {
        const ctx = '${pageContext.request.contextPath}';

        const studentSearchInput = document.getElementById('studentSearch');
        const usersTableBody = document.getElementById('usersTableBody');
        const studentRows = usersTableBody ? usersTableBody.querySelectorAll('.student-row') : [];
        const noStudentsFoundRow = document.getElementById('noStudentsFoundRow');
        const studentCountInfoSpan = document.getElementById('studentCountInfo');
        const totalStudentsSpan = document.getElementById('totalStudents');
        const displayedStudentCountSpan = document.getElementById('displayedStudentCount');
        const commentsListUl = document.getElementById('commentsList');
        const commentSearchInput = document.getElementById('commentSearch');
        const noCommentsDiv = document.getElementById('noComments');
        const commentCountSpan = document.getElementById('commentCount');
        const jsErrorDiv = document.getElementById('jsError');

        function normalizeText(str) { 
            return (str||'').toLowerCase().trim().normalize("NFD").replace(/[\u0300-\u036f]/g, ""); 
        }

      function renderFilteredUsers() {
	    const query = normalizeText(studentSearchInput.value);
	    let visibleCount = 0;
	
	    studentRows.forEach(row => {
	        const name = normalizeText(row.dataset.name); 
	        const email = normalizeText(row.dataset.email);
	        const username = normalizeText(row.dataset.username);
	        const isMatch = !query || name.includes(query) || email.includes(query) || username.includes(query);
	
	        row.classList.toggle('d-none', !isMatch);
	        if (isMatch) visibleCount++;
	    });
	
	    const totalCount = studentRows.length;
	    
	    const visibleCountSpan = document.getElementById('visibleStudentCount');
	    const totalCountSpan = document.getElementById('totalStudentCount');
	    if (visibleCountSpan) visibleCountSpan.textContent = visibleCount;
	    if (totalCountSpan) totalCountSpan.textContent = totalCount;
	    
	    studentCountInfoSpan.textContent = `(${visibleCount} / ${totalCount})`;
	    displayedStudentCountSpan.textContent = `Hiển thị: ${visibleCount}`;
	    if (noStudentsFoundRow) {
	        noStudentsFoundRow.classList.toggle('d-none', visibleCount > 0 || totalCount === 0);
	    }
	}
        function renderFilteredComments() {
             if (!commentsListUl) return;
             const query = normalizeText(commentSearchInput.value);
             let visibleCount = 0;
             const commentItems = commentsListUl.querySelectorAll('.list-item');

             commentItems.forEach(item => {
                 const textElement = item.querySelector('.cmt-left .mt-1');
                 const text = textElement ? normalizeText(textElement.textContent) : '';
                 const isMatch = !query || text.includes(query);
                 item.classList.toggle('d-none', !isMatch);
                 if(isMatch) visibleCount++;
             });

             if (noCommentsDiv) noCommentsDiv.classList.toggle('d-none', visibleCount > 0);
             if (commentCountSpan) commentCountSpan.textContent = `(${visibleCount})`;
        }

        function timeFrom(ts) { 
            if (!ts || ts === '0') return "không rõ"; 
            const t = Number(ts); 
            if(isNaN(t)) return "không rõ"; 
            const d = Math.max(1, Math.floor((Date.now()-t)/1000)); 
            if(d<60) return `${d}s trước`;
            const m=Math.floor(d/60); 
            if(m<60) return `${m} phút trước`;
            const h=Math.floor(m/60); 
            if(h<24) return `${h} giờ trước`;
            return `${Math.floor(h/24)} ngày trước`;
        }
        document.querySelectorAll('[data-timestamp]').forEach(el => {
            const ts = el.getAttribute('data-timestamp');
            el.textContent = timeFrom(ts);
        });

        document.querySelectorAll('.form-delete-comment').forEach(form => {
             form.addEventListener('submit', function(event) {
                 if (!confirm('Bạn có chắc chắn muốn xoá bình luận này?')) {
                     event.preventDefault();
                 }
             });
        });

        if (studentSearchInput) studentSearchInput.addEventListener('input', renderFilteredUsers);
        if (commentSearchInput) commentSearchInput.addEventListener('input', renderFilteredComments);

        renderFilteredUsers();
        renderFilteredComments();
        
        const activeRow = document.querySelector('.student-row.row-active');
        if (activeRow) {
            const profilePanel = document.querySelector('[data-panel="profile"]');
            if (profilePanel) {
                profilePanel.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
            }
        }
        
    } catch (error) {
        console.error('Lỗi khởi tạo trang:', error);
        const jsErrorDiv = document.getElementById('jsError');
        if (jsErrorDiv) {
            jsErrorDiv.textContent = 'Lỗi JavaScript: ' + error.message;
            jsErrorDiv.classList.remove('d-none');
        }
    }
});
</script>