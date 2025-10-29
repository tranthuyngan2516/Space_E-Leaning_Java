<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"  %>

<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>

<html lang="vi">

<head>

  <meta charset="UTF-8">

  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <title>Danh sách Khóa học</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

  <style>

    .btn-xs {

      --bs-btn-padding-y: 0.15rem;

      --bs-btn-padding-x: 0.35rem;

      --bs-btn-font-size: 0.8rem;

      border-radius: 0.35rem;

    }

    .course-card:hover {

      transform: translateY(-2px);

      transition: transform 0.15s ease, box-shadow 0.15s ease;

      box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.08) !important;

    }

    .clamp-2 {

      display: -webkit-box;

      -webkit-line-clamp: 2;

      -webkit-box-orient: vertical;

      overflow: hidden;

    }

    .course-card.discontinued {

      filter: grayscale(0.25);

      opacity: 0.85;

    }

    .course-card.discontinued .card-title,

    .course-card.discontinued .card-text {

      color: #6c757d !important;

    }

    .course-card img {

      width: 100%;

      aspect-ratio: 16/9;

      object-fit: cover;

    }

    .course-card.compact .card-body {

      padding: 0.5rem !important;

    }

    .course-card.compact .card-title {

      font-size: 0.95rem;

      line-height: 1.2;

    }

  </style>

</head>

<body>



  <main class="mt-navbar">

    <div class="container py-3">



      <c:if test="${not empty param.success}">

        <div class="alert alert-success d-flex align-items-center alert-dismissible fade show" role="alert" id="successMessage">

          <i class="bi bi-check-circle-fill me-2"></i>

          <div><c:out value="${param.success}"/></div>

          <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>

        </div>

      </c:if>



      <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">

        <div class="d-flex align-items-center gap-2">

          <i class="bi bi-layers-fill text-success fs-4"></i>

          <h2 class="m-0 fw-bold">Khoá học</h2>

          <span class="text-muted ms-2" id="courseCount">(${fn:length(courses)})</span>

        </div>

        <div class="d-flex gap-2">

          <select id="sortBy" class="form-select form-select-sm" style="min-width: 150px;">

            <option value="newest">Mới nhất</option>

            <option value="price_asc">Giá thấp → cao</option>

            <option value="price_desc">Giá cao → thấp</option>

            <option value="title_asc">A → Z</option>

          </select>

          <button class="btn btn-outline-secondary btn-sm" id="resetBtn">

            <i class="bi bi-arrow-clockwise me-1"></i> Reset

          </button>

        </div>

      </div>



      <div class="row g-3 mb-3">

        <div class="col-md-3">

          <div class="form-floating">

            <select id="filterType" class="form-select">

              <option value="">Tất cả</option>

              <option value="FREE">Miễn phí</option>

              <option value="PAID">Trả phí</option>

            </select>

            <label for="filterType"><i class="bi bi-tag-fill me-1"></i>Thể loại</label>

          </div>

        </div>

        <div class="col-md-3">

          <div class="form-floating">

            <select id="filterMode" class="form-select">

              <option value="">Tất cả</option>

              <option value="self-paced">Tự học</option>

              <option value="instructor_led">Có giảng viên</option>

            </select>

            <label for="filterMode"><i class="bi bi-tv-fill me-1"></i>Hình thức</label>

          </div>

        </div>

        <div class="col-md-3">

          <div class="form-floating">

            <select id="filterLanguage" class="form-select">

              <option value="">Tất cả</option>

              <option value="vi">Tiếng Việt</option>

              <option value="en">Tiếng Anh</option>

            </select>

            <label for="filterLanguage"><i class="bi bi-globe2 me-1"></i>Ngôn ngữ</label>

          </div>

        </div>

        <div class="col-md-3">

          <div class="input-group">

            <span class="input-group-text"><i class="bi bi-search"></i></span>

            <input id="filterSearch" type="text" class="form-control" placeholder="Tìm theo tiêu đề/mô tả…"/>

          </div>

        </div>

      </div>



      <c:if test="${not empty error}">

        <div class="alert alert-danger d-flex align-items-center" role="alert">

          <i class="bi bi-exclamation-triangle-fill me-2"></i>

          <div><c:out value="${error}"/></div>

        </div>

      </c:if>



      <!-- Data seed cho JS (ẩn) -->

      <div id="initialCourseData" style="display:none;">

        <c:forEach var="course" items="${requestScope.courses}">

          <div class="course-data-item"

               data-id="${course.id}"

               data-title="${fn:escapeXml(course.title)}"

               data-description="${fn:escapeXml(course.description)}"

               data-type="${course.type}"

               data-mode="${course.mode}"

               data-language="${course.language}"

               data-price="${course.price}"

               data-created-at="${course.createdAt}"

               data-category="${not empty course.category ? course.category : ''}"

               data-status="${not empty course.status ? course.status : 'AVAILABLE'}"

               data-image="${(not empty course.image and fn:startsWith(course.image,'/')) ? pageContext.request.contextPath : ''}${empty course.image ? '' : course.image}">

          </div>

        </c:forEach>

      </div>



      <!-- Khu vực render -->

      <section id="freeCoursesSection" class="mb-4">

        <div class="d-flex align-items-center justify-content-between mb-2">

          <div class="d-flex align-items-center gap-2">

            <span class="badge rounded-pill text-bg-info">Miễn phí</span>

            <small class="text-muted" id="freeCourseCount">(0)</small>

          </div>

        </div>

        <div class="row g-2" id="freeCoursesList"></div>

        <div class="text-center text-muted py-4 d-none" id="noFreeResults">Không có khoá học miễn phí nào.</div>

      </section>



      <section id="paidCoursesSection" class="mb-4">

        <div class="d-flex align-items-center justify-content-between mb-2">

          <div class="d-flex align-items-center gap-2">

            <span class="badge rounded-pill text-bg-success">Trả phí</span>

            <small class="text-muted" id="paidCourseCount">(0)</small>

          </div>

        </div>

        <div class="row g-2" id="paidCoursesList"></div>

        <div class="text-center text-muted py-4 d-none" id="noPaidResults">Không có khoá học trả phí phù hợp.</div>

      </section>



      <section id="discontinuedCoursesSection" class="mb-2">

        <div class="d-flex align-items-center justify-content-between mb-2">

          <div class="d-flex align-items-center gap-2">

            <span class="badge rounded-pill text-bg-secondary">Ngừng bán</span>

            <small class="text-muted" id="discontinuedCourseCount">(0)</small>

          </div>

        </div>

        <div class="row g-2" id="discontinuedCoursesList"></div>

        <div class="text-center text-muted py-4 d-none" id="noDiscontinuedResults">Không có khoá học ngừng bán.</div>

      </section>



      <div id="noOverallResults" class="text-center text-muted py-5 d-none">

        <i class="bi bi-emoji-frown fs-1 d-block mb-3"></i>

        Không tìm thấy khoá học nào phù hợp với bộ lọc hiện tại.

      </div>



    </div>

  </main>



  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>

(function(){

    const ctx = '${pageContext.request.contextPath}';



    // DOM elements

    const filterTypeSelect = document.getElementById('filterType');

    const filterModeSelect = document.getElementById('filterMode');

    const filterLanguageSelect = document.getElementById('filterLanguage');

    const filterSearchInput = document.getElementById('filterSearch');

    const sortBySelect = document.getElementById('sortBy');

    const resetBtn = document.getElementById('resetBtn');

    const initialDataContainer = document.getElementById('initialCourseData');



    // Helper functions

    function normalizeText(str){ 

        return (str||'').toLowerCase().trim().normalize('NFD').replace(/[\u0300-\u036f]/g,''); 

    }

    

    function formatVND(n){ 

        const num = Number(n||0); 

        return !num ? 'Miễn phí' : new Intl.NumberFormat('vi-VN',{

            style:'currency',

            currency:'VND',

            maximumFractionDigits:0

        }).format(num); 

    }

    

    function langLabel(l){ 

        return l==='vi' ? '🇻🇳 VI' : (l==='en' ? '🇬🇧 EN' : (l||'-')); 

    }

    

    function isNew(createdAt){ 

        return createdAt && (Date.now()-Number(createdAt)) < 14*24*60*60*1000; 

    }

    

    function isFree(c){ 

        return c.type==='FREE' || Number(c.price)===0; 

    }



    // Load initial data

    const allCoursesData = [];

    initialDataContainer.querySelectorAll('.course-data-item').forEach(function(item){

        allCoursesData.push({

            id: item.dataset.id,

            title: item.dataset.title || '',

            description: item.dataset.description || '',

            type: item.dataset.type || '',

            mode: item.dataset.mode || '',

            language: item.dataset.language || '',

            price: parseInt(item.dataset.price || '0',10),

            createdAt: parseInt(item.dataset.createdAt || '0',10),

            category: item.dataset.category || 'Other',

            status: item.dataset.status || 'AVAILABLE',

            image: item.dataset.image || 'https://placehold.co/600x400/EFEFEF/AAAAAA&text=No+Image'

        });

    });



    function createCourseCardHTML(course){

        const discontinued = course.status === 'DISCONTINUED';

        const detailUrl = ctx + '/admin/course-details?id=' + course.id;

     const editUrl = ctx + '/admin/edit?id=' + course.id;



        // Price badge

        const priceBadgeHTML = isFree(course)

            ? '<span class="badge bg-success-subtle text-success-emphasis position-absolute bottom-0 end-0 m-1">Miễn phí</span>'

            : '<span class="badge bg-danger text-light position-absolute bottom-0 end-0 m-1">' + formatVND(course.price) + '</span>';



        // New badge

        const newBadgeHTML = isNew(course.createdAt)

            ? '<span class="badge text-bg-danger position-absolute top-0 start-0 m-1">NEW</span>'

            : '';



        // Discontinued badge

        const discontinuedBadgeHTML = discontinued

            ? '<span class="badge text-bg-secondary position-absolute top-0 start-0 m-1">NGỪNG BÁN</span>'

            : '';



        // Mode display - SỬA LỖI Ở ĐÂY

        const modeDisplay = course.mode === 'instructor_led' ? 'Có GV' : (course.mode || '-');



        // Admin buttons - LUÔN HIỂN THỊ TRONG ADMIN

        const adminButtonsHTML = '<div class="d-flex justify-content-between align-items-center mt-auto gap-1">' +

            '<a href="' + editUrl + '" class="btn btn-outline-success btn-xs" title="Sửa khoá học">' +

                '<i class="bi bi-pencil"></i>' +

            '</a>' +

            '<a href="' + detailUrl + '" class="btn btn-outline-secondary btn-xs" title="Xem chi tiết">' +

                '<i class="bi bi-eye-fill"></i>' +

            '</a>' +

        '</div>';



        return '<div class="col-6 col-md-4 col-lg-3 col-xl-2">' +

               '<article class="card h-100 border-0 shadow-sm course-card compact ' + (discontinued ? 'discontinued' : '') + '">' +

                 '<div class="position-relative">' +

                   '<img src="' + course.image + '" alt="' + course.title + '" class="card-img-top rounded-top" loading="lazy" ' +

                   'onerror="this.onerror=null; this.src=\'https://placehold.co/600x400/EFEFEF/AAAAAA&text=No+Image\';">' +

                   (discontinued ? discontinuedBadgeHTML : newBadgeHTML) +

                   (!discontinued ? priceBadgeHTML : '') +

                 '</div>' +

                 '<div class="card-body p-2 d-flex flex-column">' +

                   '<h6 class="card-title mb-1 text-truncate" title="' + course.title + '">' +

                     '<a href="' + detailUrl + '" class="text-decoration-none ' + (discontinued ? 'text-muted' : 'text-dark') + '">' + course.title + '</a>' +

                   '</h6>' +

                   '<div class="small text-muted mb-1">' +

                     '<span class="me-2"><i class="bi bi-layers"></i> ' + course.category + '</span>' +

                     '<span class="me-2"><i class="bi bi-tv"></i> ' + modeDisplay + '</span>' +

                     '<span><i class="bi bi-translate"></i> ' + langLabel(course.language) + '</span>' +

                   '</div>' +

                   '<p class="card-text text-muted small clamp-2 mb-2" title="' + course.description + '">' + course.description + '</p>' +

                   adminButtonsHTML +

                 '</div>' +

               '</article>' +

             '</div>';

    }



    // Filter and render courses

    function renderCourses(){

        const typeValue = filterTypeSelect.value;

        const modeValue = filterModeSelect.value;

        const langValue = filterLanguageSelect.value;

        const searchValue = normalizeText(filterSearchInput.value);

        const sortByValue = sortBySelect.value;



        // Filter courses

        let filtered = allCoursesData.filter(course => {

            const matchesType = !typeValue || course.type === typeValue;

            const matchesMode = !modeValue || course.mode === modeValue;

            const matchesLang = !langValue || course.language === langValue;

            const matchesSearch = !searchValue || 

                normalizeText(course.title).includes(searchValue) || 

                normalizeText(course.description).includes(searchValue);

            return matchesType && matchesMode && matchesLang && matchesSearch;

        });



        // Sort courses

        switch (sortByValue){

            case 'price_asc':  filtered.sort((a,b) => a.price - b.price); break;

            case 'price_desc': filtered.sort((a,b) => b.price - a.price); break;

            case 'title_asc':  filtered.sort((a,b) => normalizeText(a.title).localeCompare(normalizeText(b.title))); break;

            case 'newest':

            default:           filtered.sort((a,b) => (b.createdAt||0) - (a.createdAt||0));

        }



        // Separate courses by type

        let freeHTML = '', paidHTML = '', discontinuedHTML = '';

        let freeCount = 0, paidCount = 0, discontinuedCount = 0;



        filtered.forEach(course => {

            const card = createCourseCardHTML(course);

            if (course.status === 'DISCONTINUED'){ 

                discontinuedHTML += card; 

                discontinuedCount++; 

            }

            else if (isFree(course)){ 

                freeHTML += card; 

                freeCount++; 

            }

            else { 

                paidHTML += card; 

                paidCount++; 

            }

        });



        // Update UI

        document.getElementById('freeCoursesList').innerHTML = freeHTML;

        document.getElementById('freeCourseCount').textContent = '(' + freeCount + ')';

        document.getElementById('noFreeResults').classList.toggle('d-none', freeCount > 0);



        document.getElementById('paidCoursesList').innerHTML = paidHTML;

        document.getElementById('paidCourseCount').textContent = '(' + paidCount + ')';

        document.getElementById('noPaidResults').classList.toggle('d-none', paidCount > 0);



        document.getElementById('discontinuedCoursesList').innerHTML = discontinuedHTML;

        document.getElementById('discontinuedCourseCount').textContent = '(' + discontinuedCount + ')';

        document.getElementById('noDiscontinuedResults').classList.toggle('d-none', discontinuedCount > 0);



        const totalVisible = freeCount + paidCount + discontinuedCount;

        document.getElementById('courseCount').textContent = '(' + totalVisible + ')';

        document.getElementById('noOverallResults').classList.toggle('d-none', totalVisible > 0);

    }



    // Event listeners

    filterTypeSelect.addEventListener('change', renderCourses);

    filterModeSelect.addEventListener('change', renderCourses);

    filterLanguageSelect.addEventListener('change', renderCourses);

    sortBySelect.addEventListener('change', renderCourses);

    filterSearchInput.addEventListener('input', renderCourses);



    resetBtn.addEventListener('click', function(){

        filterTypeSelect.value = '';

        filterModeSelect.value = '';

        filterLanguageSelect.value = '';

        filterSearchInput.value = '';

        sortBySelect.value = 'newest';

        renderCourses();

    });




    const successMessage = document.getElementById('successMessage');

    if (successMessage){

        setTimeout(() => {

            const alertInstance = bootstrap.Alert.getOrCreateInstance(successMessage);

            if (alertInstance) alertInstance.close();

        }, 3500);
    }
    renderCourses();

  })();

  </script>

</body>

</html>