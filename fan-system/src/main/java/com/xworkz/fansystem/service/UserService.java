package com.xworkz.fansystem.service;

import com.xworkz.fansystem.dto.UserDto;
import com.xworkz.fansystem.entity.UserEntity;

import java.util.List;

public interface UserService {
    void save(UserDto userDto);
    List<UserDto> getUsers();
    boolean deleteUserById(int id);
    UserDto fetchUserById(int id);
    boolean updateUser(UserDto userDto);

}
