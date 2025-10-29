(function () {
  const root = document.documentElement;
  const sidebar = document.getElementById('admin-sidebar');
  const overlay = document.getElementById('admin-overlay');

  const btnToggleCollapsed = document.getElementById('btn-toggle-collapsed');
  const iconToggleCollapsed = document.getElementById('icon-toggle-collapsed');
  const btnOpenDrawer = document.getElementById('btn-open-drawer');

  const notifWrap = document.getElementById('notif-wrap');
  const notifBtn = document.getElementById('btn-notif');
  const notifMenu = document.getElementById('notif-menu');
  const btnRefresh = document.getElementById('btn-refresh');

  // State
  let collapsed = JSON.parse(localStorage.getItem('admin-collapsed') || 'false');
  let drawerOpen = false;
  let notifOpen = false;

  function applyCollapsedUI() {
    if (!sidebar) return;
    if (collapsed) {
      sidebar.classList.add('collapsed');
      if (iconToggleCollapsed) iconToggleCollapsed.className = 'bi bi-layout-sidebar-inset';
    } else {
      sidebar.classList.remove('collapsed');
      if (iconToggleCollapsed) iconToggleCollapsed.className = 'bi bi-layout-sidebar';
    }
  }

  function setDrawer(open) {
    drawerOpen = open;
    if (!sidebar || !overlay) return;
    if (open) {
      sidebar.classList.add('drawer-open');
      overlay.classList.add('show');
    } else {
      sidebar.classList.remove('drawer-open');
      overlay.classList.remove('show');
    }
  }

  function toggleNotif() {
    notifOpen = !notifOpen;
    if (!notifMenu || !notifBtn) return;
    notifMenu.style.display = notifOpen ? 'block' : 'none';
    notifBtn.setAttribute('aria-expanded', notifOpen ? 'true' : 'false');
  }

  // Init
  applyCollapsedUI();

  // Events
  if (btnToggleCollapsed) {
    btnToggleCollapsed.addEventListener('click', function () {
      collapsed = !collapsed;
      localStorage.setItem('admin-collapsed', JSON.stringify(collapsed));
      applyCollapsedUI();
    });
  }

  if (btnOpenDrawer) {
    btnOpenDrawer.addEventListener('click', function () {
      setDrawer(true);
    });
  }

  if (overlay) {
    overlay.addEventListener('click', function () {
      setDrawer(false);
    });
  }

  if (notifBtn) {
    notifBtn.addEventListener('click', function (e) {
      e.stopPropagation();
      toggleNotif();
    });
  }

  document.addEventListener('click', function (e) {
    if (notifOpen && notifWrap && !notifWrap.contains(e.target)) {
      notifOpen = false;
      if (notifMenu) notifMenu.style.display = 'none';
      if (notifBtn) notifBtn.setAttribute('aria-expanded', 'false');
    }
  }, true);

  if (btnRefresh) {
    btnRefresh.addEventListener('click', function () {
      location.reload();
    });
  }
})();
