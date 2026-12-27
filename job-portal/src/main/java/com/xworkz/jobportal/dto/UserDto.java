package com.xworkz.jobportal.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


@Data
@AllArgsConstructor
@NoArgsConstructor
public class UserDto {
    private int id ;
    private String fullName;
    private String email;
    private long phone;
    private String password;
    private String role;
    private String qualification;
    private String skills;
    private String location;
}
