package com.xworkz.flightbooking.service;

import com.xworkz.flightbooking.dto.UserDto;
import com.xworkz.flightbooking.entity.UserEntity;

import java.util.List;

public interface UserService {
    void save(UserDto userDto);
    List<UserDto> getUsers();
    boolean deleteUserById(int id);
    UserDto getAccountById(int id);
    boolean updateAccount(UserDto userDto);

}
