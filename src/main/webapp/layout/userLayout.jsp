<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><c:if test="${not empty pageTitle}">${pageTitle} - </c:if>User Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        .shell {
            min-height: 100vh;
            display: grid;
            grid-template-columns: 260px 1fr;
            background: #f8fafc;
        }
        .side {
            position: sticky;
            top: 0;
            height: 100vh;
            background: #fff;
            border-right: 1px solid #eef2f7;
        }
        .main {
            display: grid;
            grid-template-rows: auto 1fr;
            min-width: 0;
        }

        /* Topbar styling */
        .topbar {
            position: sticky;
            top: 0;
            z-index: 10;
            background: #fff;
            border-bottom: 1px solid #eef2f7;
        }
        .topbar-in {
            height: 66px;
            display: flex;
            align-items: center;
            padding: 0 12px;
        }
        .crumb {
            align-items: center;
            gap: 8px;
            font-size: 14px;
            display: flex;
        }
        .muted {
            color: #64748b;
        }
        .dot {
            width: 4px;
            height: 4px;
            background: #cbd5e1;
            border-radius: 999px;
        }

        /* Icon button */
        .icon {
            width: 34px;
            height: 34px;
            border-radius: 10px;
            border: 1px solid #e5e7eb;
            background: #fff;
            display: grid;
            place-items: center;
            color: #0f172a;
            text-decoration: none;
            transition: all 0.2s;
        }
        .icon:hover {
            background: #f8fafc;
            text-decoration: none;
        }

        /* Dropdown menu */
        .pos {
            position: relative;
        }
        .menu {
            position: absolute;
            right: 0;
            top: calc(100% + 6px);
            min-width: 160px;
            background: #fff;
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            box-shadow: 0 12px 24px rgba(15, 23, 42, 0.08);
            padding: 6px;
            list-style: none;
            margin: 0;
        }
        .item {
            width: 100%;
            text-align: left;
            padding: 8px 10px;
            border: 0;
            border-radius: 8px;
            background: transparent;
            transition: background 0.2s;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        .item:hover {
            background: #f3f6f9;
            text-decoration: none;
        }

        /* Content area */
        .content {
            padding: 12px;
            max-width: 1100px;
            margin: 0 auto;
            width: 100%;
        }

        /* Responsive */
        @media (max-width: 991.98px) {
            .shell {
                grid-template-columns: 1fr;
            }
            .side {
                position: static;
                height: auto;
                border-right: 0;
                border-bottom: 1px solid #eef2f7;
            }
            .user-sidebar {
                min-height: auto;
                position: static;
            }
        }
    </style>
</head>
<body>
    <div class="shell">
        <!-- Sidebar -->
        <c:if test="${hideSidebar ne true}">
            <aside class="side">
                <jsp:include page="/users/components/userSidebar.jsp" flush="true"/>
            </aside>
        </c:if>

        <div class="main">
            <!-- Top Navigation -->
            <nav class="topbar">
                <div class="topbar-in">
                    <div class="crumb d-none d-md-flex">
                        <span class="muted">Tài khoản</span><span class="dot"></span><b>Quản lý</b>
                    </div>

                    <div class="ml-auto pos">
                        <a href="#" class="icon" id="gearBtn" title="Thiết lập">
                            <i class="bi bi-gear"></i>
                        </a>
                        <ul class="menu" id="gearMenu" style="display: none;">
                            <li>
                                <form method="post" action="${ctx}/logout" class="d-inline w-100">
                                    <button type="submit" class="item w-100 text-start" onclick="return confirm('Bạn có chắc muốn đăng xuất?')">
                                        <i class="bi bi-box-arrow-right me-2"></i>Đăng xuất
                                    </button>
                                </form>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>

            <!-- Main Content -->
            <div class="content">
                <c:if test="${not empty body}">
                    <jsp:include page="${body}" flush="true"/>
                </c:if>
                
                <!-- Fallback for direct content -->
                <c:if test="${not empty pageContent}">
                    ${pageContent}
                </c:if>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const gearBtn = document.getElementById('gearBtn');
            const gearMenu = document.getElementById('gearMenu');
            
            if (gearBtn && gearMenu) {
                // Toggle menu visibility
                gearBtn.addEventListener('click', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    gearMenu.style.display = gearMenu.style.display === 'block' ? 'none' : 'block';
                });
                
                // Close menu when clicking outside
                document.addEventListener('click', function(e) {
                    if (!gearBtn.contains(e.target) && !gearMenu.contains(e.target)) {
                        gearMenu.style.display = 'none';
                    }
                });
                
                // Prevent menu from closing when clicking inside it
                gearMenu.addEventListener('click', function(e) {
                    e.stopPropagation();
                });
            }
            
            // Auto-hide alerts after 5 seconds
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                setTimeout(() => {
                    if (alert.classList.contains('show')) {
                        alert.classList.remove('show');
                    } else {
                        alert.style.display = 'none';
                    }
                }, 5000);
            });
        });
    </script>
</body>
</html>