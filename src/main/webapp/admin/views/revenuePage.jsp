<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doanh thu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="${pageContext.request.contextPath}/assets/css/revenuePage.css" rel="stylesheet">
</head>
<body>
    <c:set var="revenueData" value="${requestScope.revenueData}" />
    <c:set var="dataError" value="${requestScope.dataError}" />
    <c:set var="filterError" value="${requestScope.filterError}" />
    <c:set var="maxDaily" value="${requestScope.maxDaily}" />
    <c:set var="ctx" value="${pageContext.request.contextPath}" />

    <div class="page">
        <div class="shell">
            <header class="hero">
                <h1 class="title"><i class="bi bi-cash-coin me-2"></i>Doanh thu</h1>

                <form action="${ctx}/admin/revenue" method="GET" id="filterForm">
                    <div class="filters">
                        <div class="quick">
                            <button type="submit" name="preset" value="7d" class="pill ${requestScope.preset == '7d' ? 'on' : ''}">7 ngày</button>
                            <button type="submit" name="preset" value="30d" class="pill ${requestScope.preset == '30d' or empty requestScope.preset ? 'on' : ''}">30 ngày</button>
                            <button type="submit" name="preset" value="ytd" class="pill ${requestScope.preset == 'ytd' ? 'on' : ''}">YTD</button>
                            <button type="submit" name="preset" value="all" class="pill ${requestScope.preset == 'all' ? 'on' : ''}">Toàn thời gian</button>
                        </div>

                        <div class="range">
                            <label class="me-1">Từ</label>
                            <input type="date" id="fromDate" name="fromDate" value="${fn:escapeXml(requestScope.fromDate)}"/>
                            <label class="ms-2 me-1">đến</label>
                            <input type="date" id="toDate" name="toDate" value="${fn:escapeXml(requestScope.toDate)}"/>
                        </div>

                        <div class="more">
                            <select name="mode">
                                <option value="">Tất cả hình thức</option>
                                <option value="self-paced" ${requestScope.modeFilter == 'self-paced' ? 'selected' : ''}>Tự học</option>
                                <option value="instructor_led" ${requestScope.modeFilter == 'instructor_led' ? 'selected' : ''}>Có giảng viên</option>
                            </select>
                            <select name="language">
                                <option value="">Tất cả ngôn ngữ</option>
                                <option value="vi" ${requestScope.langFilter == 'vi' ? 'selected' : ''}>Tiếng Việt</option>
                                <option value="en" ${requestScope.langFilter == 'en' ? 'selected' : ''}>Tiếng Anh</option>
                            </select>
                            <select name="category">
                                 <option value="">Tất cả danh mục</option>
                                 <option value="Java" ${requestScope.categoryFilter == 'Java' ? 'selected' : ''}>Java</option>
                                 <option value="Database" ${requestScope.categoryFilter == 'Database' ? 'selected' : ''}>Database</option>
                                 <option value="DevOps" ${requestScope.categoryFilter == 'DevOps' ? 'selected' : ''}>DevOps</option>
                                 <option value="Security" ${requestScope.categoryFilter == 'Security' ? 'selected' : ''}>Security</option>
                                 <option value="Other" ${requestScope.categoryFilter == 'Other' ? 'selected' : ''}>Other</option>
                            </select>
                            <select name="status" title="Trạng thái khoá học">
                                <option value="">Mọi trạng thái</option>
                                <option value="AVAILABLE" ${requestScope.statusFilter == 'AVAILABLE' ? 'selected' : ''}>Còn bán</option>
                                <option value="DISCONTINUED" ${requestScope.statusFilter == 'DISCONTINUED' ? 'selected' : ''}>Ngừng bán</option>
                            </select>
                            <%-- Nút Lọc --%>
                            <button type="submit" class="btn-lite" id="btnReload">
                                <i class="bi bi-funnel me-1"></i>Lọc
                            </button>
                        </div>
                    </div>
                </form>
            </header>

            <c:if test="${not empty dataError or not empty filterError}">
                <div class="alert alert-danger m-3">
                    <c:if test="${not empty dataError}"><p class="mb-0"><c:out value="${dataError}"/></p></c:if>
                    <c:if test="${not empty filterError}"><p class="mb-0"><c:out value="${filterError}"/></p></c:if>
                </div>
            </c:if>

            <section class="kpis">
                <div class="kpi">
                    <div class="kpi-label">Tổng doanh thu</div>
                    <div class="kpi-value"><fmt:formatNumber value="${revenueData.totalRevenue}" type="currency" currencyCode="VND" maxFractionDigits="0"/></div>
                    <div class="kpi-sub">Khoảng: <c:out value="${revenueData.rangeLabel}"/></div>
                </div>
                <div class="kpi">
                    <div class="kpi-label">Số đơn (PAID)</div>
                    <div class="kpi-value">${revenueData.paidOrderCount}</div>
                    <div class="kpi-sub">* Đã loại trừ các khoá học miễn phí</div>
                </div>
                <div class="kpi">
                    <div class="kpi-label">Trung bình / đơn</div>
                    <div class="kpi-value">
                        <c:choose>
                            <c:when test="${revenueData.paidOrderCount > 0}">
                                <fmt:formatNumber value="${revenueData.averageOrderValue}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                            </c:when>
                            <c:otherwise>—</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="kpi-sub">Doanh thu trung bình/người</div>
                </div>
            </section>

            <section class="card-lite">
                <div class="card-head">
                    <div class="card-title"><i class="bi bi-bar-chart-line me-1"></i>Doanh thu theo ngày</div>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty revenueData.dailyRevenueList}">
                            <div class="empty" id="emptyChart">Không có dữ liệu trong khoảng đã chọn.</div>
                        </c:when>
                        <c:otherwise>
                            <c:set var="maxHeightPx" value="100"/> <%-- Chiều cao tối đa của cột (pixels) --%>
                            <div class="bars" id="barsWrap">
                                <c:forEach var="day" items="${revenueData.dailyRevenueList}">
                                    <c:set var="barHeightPercent" value="${maxDaily > 0 ? (day.total * maxHeightPx) / maxDaily : 0}"/>
                                    <c:set var="barHeightPx" value="${barHeightPercent < 6 ? 6 : barHeightPercent}"/> <%-- Chiều cao tối thiểu 6px --%>
                                    <%-- Parse date để format --%>
                                    <fmt:parseDate value="${day.date}" pattern="yyyy-MM-dd" var="parsedDate" type="date" />
                                    <fmt:formatDate value="${parsedDate}" pattern="dd/MM" var="shortDate"/>
                                    <fmt:formatDate value="${parsedDate}" pattern="dd/MM/yyyy" var="fullDate"/>
                                    <fmt:formatNumber value="${day.total}" type="currency" currencyCode="VND" maxFractionDigits="0" var="formattedTotal"/>

                                    <div class="bar" title="${fullDate} • ${formattedTotal}">
                                        <div class="bar-col" style="height: ${barHeightPx}px;"></div>
                                        <div class="bar-label">${shortDate}</div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </section>

            <section class="card-lite">
                <div class="card-head">
                    <div class="card-title"><i class="bi bi-trophy me-1"></i>Top khoá mang doanh thu</div>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty revenueData.topCourses}">
                            <div class="empty" id="emptyTop">Chưa có doanh thu.</div>
                        </c:when>
                        <c:otherwise>
                            <table class="table table-hover align-middle mb-0" id="topTable">
                                <thead class="table-light">
                                    <tr>
                                        <th>Khoá học</th>
                                        <th>Danh mục</th>
                                        <th>Trạng thái</th>
                                        <th class="text-center">Đơn</th>
                                        <th class="text-end" style="width:160px">Doanh thu</th>
                                    </tr>
                                </thead>
                                <tbody id="topTbody">
                                    <c:forEach var="c" items="${revenueData.topCourses}">
                                        <tr>
                                            <td class="fw-semibold text-truncate" title="${c.title}"><c:out value="${c.title}"/></td>
                                            <td class="text-capitalize"><c:out value="${c.category}"/></td>
                                            <td><span class="badge ${c.status == 'DISCONTINUED' ? 'text-bg-danger' : 'text-bg-success'}">
                                                ${c.status == 'DISCONTINUED' ? 'Ngừng bán' : 'Còn bán'}
                                            </span></td>
                                            <td class="text-center">${c.count}</td>
                                            <td class="text-end"><fmt:formatNumber value="${c.revenue}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </div>
            </section>

            <section class="card-lite">
                <div class="card-head">
                    <div class="card-title"><i class="bi bi-clock-history me-1"></i>Giao dịch gần đây</div>
                </div>
                <div class="card-body p-0">
                    <c:choose>
                        <c:when test="${empty revenueData.recentOrders}">
                            <div class="empty" id="emptyRecent">Chưa có giao dịch.</div>
                        </c:when>
                        <c:otherwise>
                            <table class="table table-hover align-middle mb-0" id="recentTable">
                                <thead class="table-light">
                                    <tr>
                                        <th>Ngày</th>
                                        <th>Khoá học</th>
                                        <th>Danh mục</th>
                                        <th>Trạng thái</th>
                                        <th class="text-end" style="width:160px">Giá</th>
                                    </tr>
                                </thead>
                                <tbody id="recentTbody">
                                     <c:forEach var="o" items="${revenueData.recentOrders}">
                                         <jsp:useBean id="orderDate" class="java.util.Date"/>
                                         <c:set target="${orderDate}" property="time" value="${o.createdAt}"/>
                                         <tr>
                                             <td class="text-muted"><fmt:formatDate value="${orderDate}" pattern="dd/MM/yy HH:mm"/></td>
                                             <td class="text-truncate" title="${o.title}"><c:out value="${o.title}"/></td>
                                             <td class="text-capitalize"><c:out value="${o.category}"/></td>
                                             <td><span class="badge ${o.status == 'DISCONTINUED' ? 'text-bg-danger' : 'text-bg-success'}">
                                                ${o.status == 'DISCONTINUED' ? 'Ngừng bán' : 'Còn bán'}
                                            </span></td>
                                             <td class="text-end"><fmt:formatNumber value="${o.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                                         </tr>
                                     </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </div>
            </section>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.getElementById('filterForm');
            const fromDateInput = document.getElementById('fromDate');
            const toDateInput = document.getElementById('toDate');

            function toISO(d) {
                const y=d.getFullYear(), m=String(d.getMonth()+1).padStart(2,'0'), day=String(d.getDate()).padStart(2,'0');
                return `${y}-${m}-${day}`; 
            }
            
            function handlePresetClick(e) {
                 if (e.target.name === 'preset') {
                     if(fromDateInput) fromDateInput.value = '';
                     if(toDateInput) toDateInput.value = '';
                 }
            }
            
            function handleDateChange(e) {
                 document.querySelectorAll('.quick .pill.on').forEach(p => p.classList.remove('on'));
            }

            if (form) {
                 form.addEventListener('click', handlePresetClick);
            }
            if(fromDateInput) fromDateInput.addEventListener('change', handleDateChange);
            if(toDateInput) toDateInput.addEventListener('change', handleDateChange);

        });
    </script>
</body>
</html>