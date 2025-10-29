package com.poly.assignment;

import com.poly.assignment.beans.RevenueBeans;
import com.poly.assignment.entities.Course;
import com.poly.assignment.entities.Enrollment;
import com.poly.assignment.services.CourseServices;
import com.poly.assignment.services.EnrollmentServices;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.stream.Collectors;
@WebServlet("/admin/revenue")
public class RevenueController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final CourseServices courseService = new CourseServices();
    private final EnrollmentServices enrollmentService = new EnrollmentServices();

    private static final String ISO = "yyyy-MM-dd";
    private static final String SLASH = "dd/MM/yyyy";
    
    private SimpleDateFormat getDateFormat(String pattern) {
        SimpleDateFormat sdf = new SimpleDateFormat(pattern);
        sdf.setTimeZone(TimeZone.getTimeZone("Asia/Ho_Chi_Minh")); 
        return sdf;
    }

    private Date tryParseDate(String s) throws ParseException {
        if (s == null || s.isBlank()) return null;
        ParseException last = null;
        for (String p : new String[]{ISO, SLASH}) {
            try { 
                return getDateFormat(p).parse(s.trim()); 
            } catch (ParseException e) { last = e; }
        }
        throw last != null ? last : new ParseException("Invalid date", 0);
    }

    private Date startOfDay(Date d) {
        if (d == null) return null;
        Calendar c = Calendar.getInstance();
        c.setTime(d);
        c.set(Calendar.HOUR_OF_DAY, 0);
        c.set(Calendar.MINUTE, 0);
        c.set(Calendar.SECOND, 0);
        c.set(Calendar.MILLISECOND, 0);
        return c.getTime();
    }

    private Date endOfDay(Date d) {
        if (d == null) return null;
        Calendar c = Calendar.getInstance();
        c.setTime(d);
        c.set(Calendar.HOUR_OF_DAY, 23);
        c.set(Calendar.MINUTE, 59);
        c.set(Calendar.SECOND, 59);
        c.set(Calendar.MILLISECOND, 999);
        return c.getTime();
    }

    private String fmt(Date d, String pattern) {
        return getDateFormat(pattern).format(d);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String preset         = nv(request.getParameter("preset"), "30d");
        String fromDateStr    = nt(request.getParameter("fromDate"));
        String toDateStr      = nt(request.getParameter("toDate"));
        String modeFilter     = nt(request.getParameter("mode"));
        String langFilter     = nt(request.getParameter("language"));
        String categoryFilter = nt(request.getParameter("category"));
        String statusFilter   = nt(request.getParameter("status"));

        boolean hasExplicitDate = (!fromDateStr.isEmpty() || !toDateStr.isEmpty());
        if (hasExplicitDate) preset = "custom";

        Date fromDate = null, toDate = null;
        String rangeLabel = "Toàn thời gian";

        try {
            if (!hasExplicitDate) {
                Calendar cal = Calendar.getInstance();
                Date now = cal.getTime();
                switch (preset) {
                    case "7d":
                        toDate = endOfDay(now); 
                        cal.add(Calendar.DAY_OF_YEAR, -6); 
                        fromDate = startOfDay(cal.getTime()); 
                        break;
                    case "30d":
                        toDate = endOfDay(now); 
                        cal.add(Calendar.DAY_OF_YEAR, -29); 
                        fromDate = startOfDay(cal.getTime()); 
                        break;
                    case "ytd":
                        toDate = endOfDay(now); 
                        cal.set(Calendar.MONTH, Calendar.JANUARY); 
                        cal.set(Calendar.DAY_OF_MONTH, 1); 
                        fromDate = startOfDay(cal.getTime()); 
                        break;
                    case "all":
                    default:
                }
                if (fromDate != null || toDate != null) {
                    rangeLabel = (fromDate != null ? fmt(fromDate, SLASH) : "—") +
                                 " → " + (toDate != null ? fmt(toDate, SLASH) : "—");
                }
                request.setAttribute("fromDate", fromDate != null ? fmt(fromDate, ISO) : "");
                request.setAttribute("toDate",   toDate   != null ? fmt(toDate,   ISO) : "");
                request.setAttribute("preset", preset);
            } else {
                if (!fromDateStr.isEmpty()) fromDate = startOfDay(tryParseDate(fromDateStr));
                if (!toDateStr.isEmpty())   toDate   = endOfDay(tryParseDate(toDateStr));

                rangeLabel = (fromDate != null ? fmt(fromDate, SLASH) : "—") +
                             " → " + (toDate   != null ? fmt(toDate,   SLASH) : "—");

                request.setAttribute("fromDate", fromDateStr);
                request.setAttribute("toDate",   toDateStr);
                request.setAttribute("preset",   "");
            }
        } catch (ParseException pe) {
            request.setAttribute("filterError", "Ngày không hợp lệ. Dùng 2025-10-27 hoặc 27/10/2025.");
            fromDate = null; toDate = null; rangeLabel = "Toàn thời gian"; preset = "all";
            request.setAttribute("fromDate", "");
            request.setAttribute("toDate", "");
            request.setAttribute("preset", "all");
        }

        List<Course> allCourses;
        List<Enrollment> allEnrollments;
        String dataError = null;

        try {
            allCourses = courseService.getAllCourses();
            allEnrollments = enrollmentService.getAllEnrollmentsSortedByDate("asc");
        } catch (SQLException ex) {
            ex.printStackTrace();
            allCourses = Collections.emptyList();
            allEnrollments = Collections.emptyList();
            dataError = "Không thể tải dữ liệu doanh thu.";
        }

        RevenueBeans revenue = new RevenueBeans();
        revenue.setRangeLabel(rangeLabel);

        double maxDaily = 0d;

        if (dataError == null) {
            Map<Integer, Course> courseMap = allCourses.stream()
                    .collect(Collectors.toMap(Course::getId, c -> c));

            List<RevenueBeans.RecentOrder> paidOrders = new ArrayList<>();
            Map<String, Double> dailyMap = new HashMap<>();
            Map<Integer, RevenueBeans.TopCourse> tmpTop = new HashMap<>();

            for (Enrollment e : allEnrollments) {
                Course c = courseMap.get(e.getCourseId());
                if (c == null) continue;

                if (!"PAID".equalsIgnoreCase(nv(c.getType(), ""))) continue;
                int price = (e.getAmountPaid() != null && e.getAmountPaid() > 0)
                        ? e.getAmountPaid() : nvInt(c.getPrice());
                if (price <= 0) continue;

                Long createdAt = e.getCreatedAt();
                if (createdAt == null || createdAt == 0) continue;
                Date at = new Date(createdAt);

                if (fromDate != null && at.before(fromDate)) continue;
                if (toDate != null && at.after(toDate)) continue;

                if (!modeFilter.isEmpty() && !modeFilter.equals(nv(c.getMode(), ""))) continue;
                if (!langFilter.isEmpty() && !langFilter.equals(nv(c.getLanguage(), ""))) continue;

                String category = nv(c.getCategory(), guessCategory(c.getTitle()));
                if (!categoryFilter.isEmpty() && !categoryFilter.equals(category)) continue;

                String status = nv(c.getStatus(), "AVAILABLE");
                if (!statusFilter.isEmpty() && !statusFilter.equals(status)) continue;

                paidOrders.add(new RevenueBeans.RecentOrder(
                        String.valueOf(e.getId()), createdAt, nv(c.getTitle(), "#" + e.getCourseId()),
                        category, status, price
                ));

                String key = fmt(at, ISO);
                double sum = dailyMap.getOrDefault(key, 0d) + price;
                dailyMap.put(key, sum);

                RevenueBeans.TopCourse tc = tmpTop.computeIfAbsent(c.getId(),
                        id -> new RevenueBeans.TopCourse(c.getId(), nv(c.getTitle(), "#" + c.getId()),
                                category, status, 0, 0d));
                tc.setCount(tc.getCount() + 1);
                tc.setRevenue(tc.getRevenue() + price);
            }

            double total = paidOrders.stream().mapToDouble(RevenueBeans.RecentOrder::getPrice).sum();
            revenue.setTotalRevenue(total);
            revenue.setPaidOrderCount(paidOrders.size());
            revenue.setAverageOrderValue(paidOrders.isEmpty() ? 0 : total / paidOrders.size());

            List<RevenueBeans.DailyRevenue> dailyList = dailyMap.entrySet().stream()
                    .map(e -> new RevenueBeans.DailyRevenue(e.getKey(), e.getValue()))
                    .sorted(Comparator.comparing(RevenueBeans.DailyRevenue::getDate))
                    .collect(Collectors.toList());
            revenue.setDailyRevenueList(dailyList);
            for (RevenueBeans.DailyRevenue d : dailyList) {
                if (d.getTotal() > maxDaily) maxDaily = d.getTotal();
            }

            revenue.setTopCourses(tmpTop.values().stream()
                    .sorted(Comparator.comparing(RevenueBeans.TopCourse::getRevenue).reversed())
                    .limit(8)
                    .collect(Collectors.toList()));

            paidOrders.sort(Comparator.comparing(RevenueBeans.RecentOrder::getCreatedAt).reversed());
            revenue.setRecentOrders(paidOrders.stream().limit(10).collect(Collectors.toList()));
        }

        request.setAttribute("revenueData", revenue);
        request.setAttribute("dataError", dataError);
        request.setAttribute("maxDaily", maxDaily);

        request.setAttribute("preset", preset);
        request.setAttribute("modeFilter", modeFilter);
        request.setAttribute("langFilter", langFilter);
        request.setAttribute("categoryFilter", categoryFilter);
        request.setAttribute("statusFilter", statusFilter);

        request.setAttribute("pageTitle", "Admin - Revenue");
        request.setAttribute("breadcrumb", "Admin › Revenue");
        request.setAttribute("body", "/admin/views/revenuePage.jsp");
        request.getRequestDispatcher("/layout/adminLayout.jsp").forward(request, response);
    }

    private static String nt(String s){ return s == null ? "" : s.trim(); }
    private static String nv(String s, String def){ return (s == null || s.trim().isEmpty()) ? def : s.trim(); }
    private static int nvInt(Integer v){ return v == null ? 0 : v; }
    private static String guessCategory(String title){
        String t = String.valueOf(title).toLowerCase();
        if (t.contains("java") || t.contains("spring")) return "Java";
        if (t.contains("sql") || t.contains("database")) return "Database";
        if (t.contains("docker") || t.contains("kubernetes") || t.contains("microservice")) return "DevOps";
        if (t.contains("security")) return "Security";
        return "Other";
    }
}