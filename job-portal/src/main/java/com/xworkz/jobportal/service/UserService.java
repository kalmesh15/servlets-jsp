package com.xworkz.jobportal.service;

import com.xworkz.jobportal.dto.UserDto;

import java.util.List;

public interface UserService {
    void save(UserDto userDto);
    List<UserDto> getUsers();
    boolean deleteUserById(int id);
    UserDto fetchAccountById(int id);
    boolean updateAccount(UserDto userDto);
}
