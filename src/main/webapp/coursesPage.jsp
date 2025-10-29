<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html>
<head>
    <title>Khóa học</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/header.css" />

    <style>
        .mt-navbar { /* margin-top: 84px; */ }
        .course-card img { width: 100%; aspect-ratio: 16/9; object-fit: cover; }
        .course-card.compact .card-body { padding: 0.5rem !important; }
        .course-card.compact .card-title { font-size: 0.95rem; line-height: 1.2; }
        .btn-xs { padding: 0.15rem 0.35rem; font-size: 0.8rem; border-radius: 0.35rem; }
        .course-card:hover { transform: translateY(-2px); transition: transform 0.15s ease, box-shadow 0.15s ease; box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.08) !important; }
        .clamp-2 { display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .loading-spinner { display: inline-block; width: 1rem; height: 1rem; border: 2px solid #f3f3f3; border-top: 2px solid #3498db; border-radius: 50%; animation: spin 1s linear infinite; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        /* Make sure link covering the card doesn't change text color */
        a.text-decoration-none h6,
        a.text-decoration-none p,
        a.text-decoration-none div {
            color: inherit; /* Inherit color from parent */
        }
        a.text-decoration-none .card-title {
            color: #212529 !important; /* Keep title dark */
        }
         a.text-decoration-none .text-muted {
            color: #6c757d !important; /* Keep muted text muted */
        }
    </style>
</head>
<body>
    <jsp:include page="/layout/header.jsp"/>

    <main class="mt-navbar">
        <div class="container py-3">
            <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
                <div class="d-flex align-items-center gap-2">
                    <i class="bi bi-layers-fill text-success fs-4"></i>
                    <h2 class="m-0 fw-bold">Khoá học</h2>
                    <span class="text-muted ms-2" id="courseCount">(${fn:length(courses)})</span>
                </div>
                <div class="d-flex gap-2">
                    <select id="sortBy" class="form-select form-select-sm">
                        <option value="newest">Mới nhất</option>
                        <option value="price_asc">Giá thấp → cao</option>
                        <option value="price_desc">Giá cao → thấp</option>
                        <option value="title_asc">A → Z</option>
                    </select>
                    <button class="btn btn-outline-secondary btn-sm" onclick="resetFilters()">
                        <i class="bi bi-arrow-clockwise me-1"></i> Reset
                    </button>
                </div>
            </div>

            <div class="row g-3 mb-3">
                <div class="col-md-3">
                    <div class="form-floating">
                        <select id="type" class="form-select">
                            <option value="">Tất cả</option>
                            <option value="FREE">Miễn phí</option>
                            <option value="PAID">Trả phí</option>
                        </select>
                        <label for="type"><i class="bi bi-tag-fill me-1"></i>Thể loại</label>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="form-floating">
                        <select id="mode" class="form-select">
                            <option value="">Tất cả</option>
                            <option value="self-paced">Tự học</option>
                            <option value="instructor_led">Có giảng viên</option>
                        </select>
                        <label for="mode"><i class="bi bi-tv-fill me-1"></i>Hình thức</label>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="form-floating">
                        <select id="language" class="form-select">
                            <option value="">Tất cả</option>
                            <option value="vi">Tiếng Việt</option>
                            <option value="en">Tiếng Anh</option>
                        </select>
                        <label for="language"><i class="bi bi-globe2 me-1"></i>Ngôn ngữ</label>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-search"></i></span>
                        <input id="search" type="text" class="form-control"
                               placeholder="Tìm theo tiêu đề/mô tả/danh mục…">
                    </div>
                </div>
            </div>

            <c:if test="${not empty param.success}">
                <div class="alert alert-success d-flex align-items-center" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i>
                    <div>${param.success}</div>
                </div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger d-flex align-items-center" role="alert">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    <div>${error}</div>
                </div>
            </c:if>

            <div id="coursesContainer">
                <c:choose>
                    <c:when test="${empty courses}">
                        <div class="alert alert-info d-flex align-items-center" role="alert">
                            <i class="bi bi-info-circle-fill me-2"></i>
                            <div>Không có khóa học nào.</div>
                        </div>
                    </c:when>
                    <c:otherwise>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>

  <script>
    const ctx = "${ctx}";

    function esc(s){
      s = (s==null?'':String(s));
      return s.replace(/&/g,'&amp;')
              .replace(/</g,'&lt;')
              .replace(/>/g,'&gt;')
              .replace(/"/g,'&quot;')
              .replace(/'/g,'&apos;');
    }

    function norm(s) {
        return (s || '').toLowerCase().trim();
    }

    function guessCategory(title = '') {
        const t = title.toLowerCase();
        if (t.includes('java') || t.includes('spring')) return 'Java';
        if (t.includes('sql') || t.includes('database')) return 'Database';
        if (t.includes('docker') || t.includes('kubernetes') || t.includes('microservice')) return 'DevOps';
        if (t.includes('security')) return 'Security';
        return 'Other';
    }

    function formatVND(n) {
        const num = Number(n || 0);
        if (!num) return 'Miễn phí';
        return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND', maximumFractionDigits: 0 }).format(num);
    }

    function langLabel(l) {
        if (l === 'vi') return '🇻🇳 VI';
        if (l === 'en') return '🇬🇧 EN';
        return l || '-';
    }

    function isNew(createdAt) {
        return createdAt && (Date.now() - Number(createdAt)) < (1000 * 60 * 60 * 24 * 14);
    }

    const allCourses = [
        <c:forEach var="course" items="${courses}" varStatus="status">
        {
            id: ${course.id},
            title: "${fn:escapeXml(course.title)}",
            description: "${fn:escapeXml(course.description)}",
            price: ${course.price},
            type: "${course.type}",
            mode: "${course.mode}",
            language: "${course.language}",
            category: "${course.category}",
            image: (function(){
                const imgPath = "${course.image}";
                if (!imgPath) {
                    return "${ctx}/images/placeholder-16x9.jpg";
                } else if (imgPath.startsWith('http')) {
                    return imgPath;
                } else {
                    return "${ctx}" + (imgPath.startsWith('/') ? imgPath : '/' + imgPath);
                }
            })(),
            createdAt: ${course.createdAt},
            status: "${course.status}"
        }<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ];

    const isAdmin = ${isAdmin};
    function getFilteredCourses() {
        const typeFilter = document.getElementById('type').value;
        const modeFilter = document.getElementById('mode').value;
        const languageFilter = document.getElementById('language').value;
        const searchFilter = document.getElementById('search').value.toLowerCase();

        return allCourses.filter(course => {
            const isNotDiscontinued = course.status !== 'DISCONTINUED'; 

            const matchesType = !typeFilter || course.type === typeFilter;
            const matchesMode = !modeFilter || course.mode === modeFilter;
            const matchesLanguage = !languageFilter || course.language === languageFilter;
            const matchesSearch = !searchFilter ||
                norm(course.title).includes(searchFilter) ||
                norm(course.description).includes(searchFilter) ||
                norm(course.category || guessCategory(course.title)).includes(searchFilter);

            return isNotDiscontinued && matchesType && matchesMode && matchesLanguage && matchesSearch;
        });
    }
    function getSortedCourses(courses) {
        const sortBy = document.getElementById('sortBy').value;
        const arr = [...courses];
        switch (sortBy) {
            case 'price_asc': return arr.sort((a, b) => Number(a.price || 0) - Number(b.price || 0));
            case 'price_desc': return arr.sort((a, b) => Number(b.price || 0) - Number(a.price || 0));
            case 'title_asc': return arr.sort((a, b) => norm(a.title).localeCompare(norm(b.title)));
            case 'newest': default: return arr.sort((a, b) => Number(b.createdAt || 0) - Number(a.createdAt || 0));
        }
    }

    function groupByCategory(courses) {
        const groups = {};
        for (const course of courses) {
            const cat = course.category || guessCategory(course.title);
            if (!groups[cat]) groups[cat] = [];
            groups[cat].push(course);
        }
        return groups;
    }

    function renderCourses() {
        const filtered = getFilteredCourses();
        const sorted = getSortedCourses(filtered);
        const categories = groupByCategory(sorted);
        document.getElementById('courseCount').textContent = '(' + sorted.length + ')';
        const container = document.getElementById('coursesContainer');

        if (sorted.length === 0) {
            container.innerHTML = '<div class="alert alert-warning d-flex align-items-center" role="alert"><i class="bi bi-search me-2"></i><div>Không tìm thấy khóa học nào phù hợp với bộ lọc.</div></div>';
            return;
        }

        let html = '';
        const categoryOrder = Object.keys(categories).sort((a, b) => a.localeCompare(b));

        categoryOrder.forEach(cat => {
            html += '<section class="mb-4"><div class="d-flex align-items-center justify-content-between mb-2"><div class="d-flex align-items-center gap-2"><span class="badge rounded-pill text-bg-success">' + esc(cat) + '</span><small class="text-muted">(' + categories[cat].length + ')</small></div></div><div class="row g-2">';

            categories[cat].forEach(course => {
                const courseUrl = isAdmin ? ctx + '/admin/course-details?id=' + course.id : ctx + '/course-details?id=' + course.id;
                const editUrl = ctx + '/admin/edit-course?id=' + course.id;
                const priceDisplay = formatVND(course.price);
                const languageDisplay = langLabel(course.language);
                const modeDisplay = course.mode === 'instructor_led' ? 'Có GV' : (course.mode || '-');
                const categoryDisplay = course.category || guessCategory(course.title);
                const isNewCourse = isNew(course.createdAt);
                const newBadge = isNewCourse ? '<span class="badge text-bg-danger position-absolute top-0 start-0 m-1">NEW</span>' : '';

                html += '<div class="col-6 col-md-4 col-lg-3 col-xl-2">' +
                        '<a href="' + courseUrl + '" class="text-decoration-none">' +
                        '<article class="card h-100 border-0 shadow-sm course-card compact">' +
                        '<div class="position-relative">' +
                        '<img src="' + esc(course.image) + '" alt="' + esc(course.title) + '" ' +
                        'class="card-img-top rounded-top" loading="lazy" ' +
                        'onerror="this.src=\'' + ctx + '/images/placeholder-16x9.jpg\'">' +
                        newBadge +
                        '<span class="badge bg-danger text-light position-absolute bottom-0 end-0 m-1">' +
                        esc(priceDisplay) + '</span></div>' +
                        '<div class="card-body p-2 d-flex flex-column">' +
                        '<h6 class="card-title mb-1 text-truncate text-dark" title="' + esc(course.title) + '">' +
                        esc(course.title) + '</h6>' +
                        '<div class="small text-muted mb-1">' +
                        '<span class="me-2"><i class="bi bi-layers"></i> ' + esc(categoryDisplay) + '</span>' +
                        '<span class="me-2"><i class="bi bi-tv"></i> ' + esc(modeDisplay) + '</span>' +
                        '<span><i class="bi bi-translate"></i> ' + esc(languageDisplay) + '</span>' +
                        '</div>' +
                        '<p class="card-text text-muted small clamp-2 mb-2" title="' + esc(course.description) + '">' +
                        esc(course.description) + '</p>';

                if (isAdmin) {
                    html += '<div class="d-flex justify-content-between align-items-center mt-auto">' +
                            '<a href="' + editUrl + '" class="btn btn-outline-success btn-xs">' +
                            '<i class="bi bi-pencil"></i></a>' +
                            '<a href="' + courseUrl + '" class="btn btn-outline-secondary btn-xs">' +
                            '<i class="bi bi-eye-fill"></i></a></div>';
                }

                html += '</div></article>' +
                        '</a>' +
                        '</div>';
            });
            html += '</div></section>';
        });
        container.innerHTML = html;
    }

    function resetFilters() {
        document.getElementById('type').value = '';
        document.getElementById('mode').value = '';
        document.getElementById('language').value = '';
        document.getElementById('search').value = '';
        document.getElementById('sortBy').value = 'newest';
        renderCourses();
    }

    document.addEventListener('DOMContentLoaded', function() {
        document.getElementById('type').addEventListener('change', renderCourses);
        document.getElementById('mode').addEventListener('change', renderCourses);
        document.getElementById('language').addEventListener('change', renderCourses);
        document.getElementById('search').addEventListener('input', renderCourses);
        document.getElementById('sortBy').addEventListener('change', renderCourses);
        renderCourses();
        if (new URLSearchParams(window.location.search).has('success')) {
            const url = new URL(window.location);
            url.searchParams.delete('success');
            window.history.replaceState({}, '', url);
        }
    });
</script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>