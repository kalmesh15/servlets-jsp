package com.xworkz.fansystem.dao;

import com.xworkz.fansystem.entity.UserEntity;

import java.util.List;

public interface UserDao {
    void  save(UserEntity entity);
    List<UserEntity> getUsers();
    boolean deleteUserById(int id);
    UserEntity fetchUserById(int id);
    boolean updateUser(UserEntity userEntity);
}
