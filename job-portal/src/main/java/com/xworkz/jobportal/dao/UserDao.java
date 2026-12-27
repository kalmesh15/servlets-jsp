package com.xworkz.jobportal.dao;

import com.xworkz.jobportal.dto.UserDto;
import com.xworkz.jobportal.entity.UserEntity;

import java.util.List;

public interface UserDao {
    void save(UserEntity entity);
    List<UserEntity> getUsers();
    boolean deleteUserById(int id);
    UserEntity fetchAccountById(int id);
    boolean updateAccount(UserEntity userEntity);
}
