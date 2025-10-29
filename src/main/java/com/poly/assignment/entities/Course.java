package com.poly.assignment.entities;

import lombok.*;

@Data 
@NoArgsConstructor
@AllArgsConstructor
public class Course {
    private int id;
    private String title;
    private String description;
    private int price;
    private String type;
    private String mode;
    private String language;
    private String image;
    private String category;
    private String status;
    private Long createdAt;
    private Long updatedAt;

}