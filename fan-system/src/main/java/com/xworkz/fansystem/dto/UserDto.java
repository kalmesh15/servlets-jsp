package com.xworkz.fansystem.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class UserDto {
    private int id ;
    private String fullName;
    private String email;
    private long phone;
    private String password;
    private String fanType;
    private int quantity;
    private String address;
    private String city;
}
