package com.poly.assignment.beans; 

import java.util.List;
import java.util.Map;
import lombok.*;

@Data 
@NoArgsConstructor
@AllArgsConstructor
public class RevenueBeans {
    private double totalRevenue;
    private int paidOrderCount;
    private double averageOrderValue;
    private String rangeLabel; 

    private List<DailyRevenue> dailyRevenueList; 

    private List<TopCourse> topCourses;

    private List<RecentOrder> recentOrders;

    @Data @AllArgsConstructor public static class DailyRevenue {
        private String date; 
        private double total;
    }

    @Data @AllArgsConstructor public static class TopCourse {
        private int id;
        private String title;
        private String category;
        private String status;
        private int count;
        private double revenue;
    }

    @Data @AllArgsConstructor public static class RecentOrder {
        private String id; 
        private long createdAt;
        private String title;
        private String category;
        private String status;
        private int price;
    }
}