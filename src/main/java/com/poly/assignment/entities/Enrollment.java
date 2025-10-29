package com.poly.assignment.entities;

import lombok.*;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Enrollment {
    private int id;
    private int userId;
    private int courseId;
    private Integer amountPaid;
    private Long createdAt;  
    private String gateway;
    private Long purchasedAt; 
    private String status;
    private Course course;
    
    
    
    
}