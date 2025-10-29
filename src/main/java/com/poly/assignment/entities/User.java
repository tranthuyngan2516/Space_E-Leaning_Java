package com.poly.assignment.entities;

import lombok.*;
import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class User implements Serializable{
    private static final long serialVersionUID = 1L;
    private int id;
    private String username;
    private String password;
    private String role;
    private String email;
    private String firstName;
    private String lastName;
    private String avatar;
    private String gender;
    private Long createdAt; 
    private Integer enrollCount; 
    
  

}