package com.xworkz.fansystem.service.impl;

import com.xworkz.fansystem.dao.UserDao;
import com.xworkz.fansystem.dao.impl.UserDaoImpl;
import com.xworkz.fansystem.dto.UserDto;
import com.xworkz.fansystem.entity.UserEntity;
import com.xworkz.fansystem.service.UserService;

import java.util.ArrayList;
import java.util.List;

public class UserServiceImpl implements UserService {
    UserDao userDao= new UserDaoImpl();

    @Override
    public void save(UserDto userDto) {
        UserEntity userEntity= new UserEntity();
        userEntity.setFullName(userDto.getFullName());
        userEntity.setEmail(userDto.getEmail());
        userEntity.setPhone(userDto.getPhone());
        userEntity.setPassword(userDto.getPassword());
        userEntity.setFanType(userDto.getFanType());
        userEntity.setQuantity(userDto.getQuantity());
        userEntity.setAddress(userDto.getAddress());
        userEntity.setCity(userDto.getCity());


        userDao.save(userEntity);

    }

    @Override
    public List<UserDto> getUsers() {
        List<UserDto> userDtos= new ArrayList<>();

        List<UserEntity> userEntities=userDao.getUsers();
        userEntities.stream().forEach(userEntity -> {
            if(userEntity!=null){
                UserDto userDto=new UserDto();
                userDto.setId(userEntity.getId());
                userDto.setFanType(userEntity.getFanType());
                userDto.setFullName(userEntity.getFullName());
                userDto.setEmail(userEntity.getEmail());
                userDto.setPhone(userEntity.getPhone());
                userDto.setPassword(userEntity.getPassword());
                userDto.setQuantity(userEntity.getQuantity());
                userDto.setCity(userEntity.getCity());
                userDto.setAddress(userEntity.getAddress());

           userDtos.add(userDto);
            }
        });


        return userDtos;
    }

    @Override
    public boolean deleteUserById(int id) {
        return userDao.deleteUserById(id) ;
    }

    @Override
    public UserDto fetchUserById(int id) {
        UserEntity userEntity= userDao.fetchUserById(id);
        UserDto userDto = new UserDto();
        userDto.setId(userEntity.getId());
        userDto.setFanType(userEntity.getFanType());
        userDto.setFullName(userEntity.getFullName());
        userDto.setEmail(userEntity.getEmail());
        userDto.setPhone(userEntity.getPhone());
        userDto.setQuantity(userEntity.getQuantity());
        userDto.setCity(userEntity.getCity());
        userDto.setAddress(userEntity.getAddress());
        return userDto;
    }

    @Override
    public boolean updateUser(UserDto userDto) {
        UserEntity userEntity= new UserEntity();
        userEntity.setId(userDto.getId());
        userEntity.setFullName(userDto.getFullName());
        userEntity.setEmail(userDto.getEmail());
        userEntity.setPhone(userDto.getPhone());
        userEntity.setFanType(userDto.getFanType());
        userEntity.setQuantity(userDto.getQuantity());
        userEntity.setAddress(userDto.getAddress());
        userEntity.setCity(userDto.getCity());

        return userDao.updateUser(userEntity);
    }
}
