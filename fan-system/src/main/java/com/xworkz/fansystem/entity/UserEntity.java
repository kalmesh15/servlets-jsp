package com.xworkz.fansystem.entity;


import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "user_table")
public class UserEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private int id ;
    @Column(name = "full_name")
    private String fullName;
    private String email;
    private long phone;
    private String password;
    @Column(name = "fan_type")
    private String fanType;
    private int quantity;
    private String address;
    private String city;
}
