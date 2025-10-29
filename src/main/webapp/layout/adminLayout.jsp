<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <c:set var="ctx" value="${pageContext.request.contextPath}" />
  <title><c:out value="${empty pageTitle ? 'Admin Panel' : pageTitle}"/></title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"/>

<link rel="stylesheet" href="${ctx}/assets/css/adminLayout.css?v=1"/>
<link rel="stylesheet" href="${ctx}/assets/css/adminSidebar.css?v=1"/>
<link rel="stylesheet" href="${ctx}/assets/css/adminPanel.css?v=1"/>

</head>
<body>
  <div class="admin-shell">
    <div class="admin-overlay" id="admin-overlay" aria-hidden="true"></div>

    <jsp:include page="/admin/components/adminSidebar.jsp" />

    <div class="admin-main">
      <nav class="admin-nav" id="navbarBlur">
        <div class="nav-left">
          <button class="btn-icon d-xl-none" id="btn-open-drawer" aria-label="Toggle sidebar">
            <i class="bi bi-list"></i>
          </button>
          <button class="btn-icon d-none d-xl-inline-flex" id="btn-toggle-collapsed"
                  aria-controls="admin-sidebar" aria-expanded="false" title="Thu gọn/Mở rộng sidebar">
            <i id="icon-toggle-collapsed" class="bi bi-layout-sidebar"></i>
          </button>
          <div class="nav-breadcrumb">
            <span class="crumb"><c:out value="${empty breadcrumb ? 'Admin › Dashboard' : breadcrumb}"/></span>
          </div>
        </div>

        <div class="nav-right">
          <div class="search">
            <i class="bi bi-search"></i>
            <input id="admin-search" type="search" placeholder="Tìm nhanh"/>
          </div>
          <button class="btn-icon" id="btn-refresh" title="Làm mới">
            <i class="bi bi-arrow-clockwise"></i>
          </button>
          <div class="menu-wrap" id="notif-wrap">
            <button id="btn-notif" class="btn-primary" aria-haspopup="menu" aria-expanded="false" title="Cài đặt">
              <i class="bi bi-gear"></i>
            </button>
            <ul id="notif-menu" class="dropdown-sheet" role="menu" style="display:none;">
              <li role="menuitem">
                <a class="dropdown-item" href="${ctx}/admin/panel">
                  <i class="bi bi-speedometer2 me-2"></i>Bảng tổng quan
                </a>
              </li>
              <li><hr class="dropdown-divider"/></li>
              <li role="menuitem">
                <a class="dropdown-item text-danger" href="${ctx}/signin">
                  <i class="bi bi-box-arrow-right me-2"></i>Đăng xuất
                </a>
              </li>
            </ul>
          </div>
        </div>
      </nav>
	<main class="admin-content">
	    <c:choose>
	        <%-- Kiểm tra xem 'body' có tồn tại và không rỗng không --%>
	        <c:when test="${not empty body}">
	            <%-- Import trực tiếp giá trị của 'body' --%>
	            <jsp:include page="${body}" />
	        </c:when>
	        <c:otherwise>
	            <%-- Hiển thị lỗi nếu 'body' không được truyền vào --%>
	            <div class="container-fluid">
	                <div class="alert alert-warning">Lỗi layout: Controller chưa đặt thuộc tính 'body'.</div>
	            </div>
	        </c:otherwise>
	    </c:choose>
	</main>
    </div>
  </div>

  <!-- JS vendor -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

  <script>
  (function(){
    const root = document.documentElement;
    const sidebar = document.getElementById('admin-sidebar');
    const overlay = document.getElementById('admin-overlay');
    const btnOpenDrawer = document.getElementById('btn-open-drawer');
    const btnToggleCollapsed = document.getElementById('btn-toggle-collapsed');
    const iconToggle = document.getElementById('icon-toggle-collapsed');

    // state collapse (desktop)
    let collapsed = JSON.parse(localStorage.getItem('admin-collapsed') || 'false');
    applyCollapsed();

    function applyCollapsed(){
      if (!sidebar) return;
      sidebar.classList.toggle('collapsed', collapsed);
      iconToggle.className = collapsed ? 'bi bi-layout-sidebar-inset' : 'bi bi-layout-sidebar';
      localStorage.setItem('admin-collapsed', JSON.stringify(collapsed));
    }

    btnToggleCollapsed?.addEventListener('click', () => {
      collapsed = !collapsed;
      applyCollapsed();
    });

    // drawer (mobile)
    function openDrawer(){
      sidebar?.classList.add('drawer-open');
      overlay?.classList.add('show');
    }
    function closeDrawer(){
      sidebar?.classList.remove('drawer-open');
      overlay?.classList.remove('show');
    }
    btnOpenDrawer?.addEventListener('click', openDrawer);
    overlay?.addEventListener('click', closeDrawer);

    // notif menu
    const btnNotif = document.getElementById('btn-notif');
    const menu = document.getElementById('notif-menu');
    const wrap = document.getElementById('notif-wrap');
    btnNotif?.addEventListener('click', (e) => {
      e.stopPropagation();
      const show = menu.style.display !== 'block';
      menu.style.display = show ? 'block' : 'none';
      btnNotif.setAttribute('aria-expanded', show ? 'true' : 'false');
    });
    document.addEventListener('click', (e) => {
      if (!wrap?.contains(e.target)) {
        menu.style.display = 'none';
        btnNotif?.setAttribute('aria-expanded','false');
      }
    });

    // refresh
    document.getElementById('btn-refresh')?.addEventListener('click', () => location.reload());
  })();
  </script>
</body>
</html>
