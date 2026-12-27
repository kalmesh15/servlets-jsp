package com.xworkz.flightbooking.service.impl;

import com.xworkz.flightbooking.dao.UserDao;
import com.xworkz.flightbooking.dao.impl.UserDaoImpl;
import com.xworkz.flightbooking.dto.UserDto;
import com.xworkz.flightbooking.entity.UserEntity;
import com.xworkz.flightbooking.service.UserService;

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
        userEntity.setDateOfBirth(userDto.getDateOfBirth());
        userEntity.setGender(userDto.getGender());
        userEntity.setPassportNumber(userDto.getPassportNumber());
        userEntity.setCity(userDto.getCity());


        userDao.save(userEntity);

    }

    @Override
    public List<UserDto> getUsers() {
        List<UserDto> userDtos= new ArrayList<>();
        List<UserEntity> userEntities=userDao.getUsers();
        userEntities.forEach(userEntity-> {
                    if (userEntity != null) {
                        UserDto userDto=new UserDto();
                        userDto.setId(userEntity.getId());
                        userDto.setDateOfBirth(userEntity.getDateOfBirth());
                        userDto.setFullName(userEntity.getFullName());
                        userDto.setEmail(userEntity.getEmail());
                        userDto.setPhone(userEntity.getPhone());
                        userDto.setPassword(userEntity.getPassword());
                        userDto.setGender(userEntity.getGender());
                        userDto.setCity(userEntity.getCity());
                        userDto.setPassportNumber(userEntity.getPassportNumber());
                    userDtos.add(userDto);
                    }
                }
        );

        return userDtos;
    }

    @Override
    public boolean deleteUserById(int id) {
        return userDao.deleteUserById(id) ;
    }

    @Override
    public UserDto getAccountById(int id) {
        UserEntity userEntity=userDao.getAccountById(id);
        UserDto userDto= new UserDto();

        userDto.setId(userEntity.getId());
        userDto.setFullName(userEntity.getFullName());
        userDto.setEmail(userEntity.getEmail());
        userDto.setDateOfBirth(userEntity.getDateOfBirth());
        userDto.setGender(userEntity.getGender());
        userDto.setPassportNumber(userEntity.getPassportNumber());
        userDto.setCity(userEntity.getCity());
        userDto.setPhone(userEntity.getPhone());

        return userDto;
    }

    @Override
    public boolean updateAccount(UserDto userDto) {
        UserEntity userEntity = new UserEntity();
        userEntity.setId(userDto.getId());
        userEntity.setFullName(userDto.getFullName());
        userEntity.setEmail(userDto.getEmail());
        userEntity.setPhone(userDto.getPhone());
        userEntity.setPassword(userDto.getPassword());
        userEntity.setDateOfBirth(userDto.getDateOfBirth());
        userEntity.setGender(userDto.getGender());
        userEntity.setPassportNumber(userDto.getPassportNumber());
        userEntity.setCity(userDto.getCity());
        return userDao.updateAccount(userEntity);
    }
}
