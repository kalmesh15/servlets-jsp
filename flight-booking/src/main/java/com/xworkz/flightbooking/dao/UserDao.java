package com.xworkz.flightbooking.dao;

import com.xworkz.flightbooking.entity.UserEntity;

import java.util.List;

public interface UserDao {
    void  save(UserEntity entity);
    List<UserEntity> getUsers();
    boolean deleteUserById(int id);
    UserEntity getAccountById(int id);
    boolean updateAccount(UserEntity userEntity);
}
