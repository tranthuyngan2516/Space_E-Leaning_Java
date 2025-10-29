package com.poly.assignment.entities;

import lombok.*;
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Comment {
    private int id;
    private int courseId;
    private int userId;
    private String text;
    private Integer parentId;
    private int likes;
    private Long createdAt;
    private transient User user;
    private String username;
    private String userAvatar;
    private String userRole;
    
    private String timeAgo;
    
    private String courseTitle;  
    private String courseImage;

}
