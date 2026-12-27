package com.xworkz.jobportal.service.impl;

import com.xworkz.jobportal.dao.UserDao;
import com.xworkz.jobportal.dao.impl.UserDaoImpl;
import com.xworkz.jobportal.dto.UserDto;
import com.xworkz.jobportal.entity.UserEntity;
import com.xworkz.jobportal.service.UserService;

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
        userEntity.setRole(userDto.getRole());
        userEntity.setSkills(userDto.getSkills());
        userEntity.setQualification(userDto.getQualification());
        userEntity.setLocation(userDto.getLocation());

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
                userDto.setSkills(userEntity.getSkills());
                userDto.setFullName(userEntity.getFullName());
                userDto.setEmail(userEntity.getEmail());
                userDto.setPhone(userEntity.getPhone());
                userDto.setPassword(userEntity.getPassword());
                userDto.setQualification(userEntity.getQualification());
                userDto.setRole(userEntity.getRole());
                userDto.setLocation(userEntity.getLocation());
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
    public UserDto fetchAccountById(int id) {
        UserDto userDto= new UserDto();
        UserEntity userEntity=userDao.fetchAccountById(id);

        userDto.setId(userEntity.getId());
        userDto.setFullName(userEntity.getFullName());
        userDto.setEmail(userEntity.getEmail());
        userDto.setPhone(userEntity.getPhone());
        userDto.setQualification(userEntity.getQualification());
        userDto.setRole(userEntity.getRole());
        userDto.setSkills(userEntity.getSkills());
        userDto.setLocation(userEntity.getLocation());

        return  userDto;
    }

    @Override
    public boolean updateAccount(UserDto userDto) {
        UserEntity userEntity= new UserEntity();
        userEntity.setId(userDto.getId());
        userEntity.setFullName(userDto.getFullName());
        userEntity.setEmail(userDto.getEmail());
        userEntity.setPhone(userDto.getPhone());
        userEntity.setRole(userDto.getRole());
        userEntity.setSkills(userDto.getSkills());
        userEntity.setQualification(userDto.getQualification());
        userEntity.setLocation(userDto.getLocation());



        return userDao.updateAccount(userEntity);
    }
}
