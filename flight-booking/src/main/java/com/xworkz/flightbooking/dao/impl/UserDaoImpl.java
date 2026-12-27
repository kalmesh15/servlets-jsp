package com.xworkz.flightbooking.dao.impl;

import com.xworkz.flightbooking.dao.UserDao;
import com.xworkz.flightbooking.entity.UserEntity;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

import java.util.List;

public class UserDaoImpl implements UserDao {
    EntityManagerFactory entityManagerFactory= Persistence.createEntityManagerFactory("com.xworkz");

    @Override
    public void save(UserEntity entity) {
        EntityManager entityManager=entityManagerFactory.createEntityManager();
        entityManager.getTransaction().begin();
        entityManager.persist(entity);
        entityManager.getTransaction().commit();
        entityManager.close();

    }

    @Override
    public List<UserEntity> getUsers() {
        EntityManager entityManager=entityManagerFactory.createEntityManager();
        List<UserEntity> userEntities=entityManager.createQuery("select u from UserEntity u").getResultList();
        entityManager.close();

        return  userEntities;
    }

    @Override
    public boolean deleteUserById(int id) {
        EntityManager entityManager= entityManagerFactory.createEntityManager();
        entityManager.getTransaction().begin();
        entityManager.createQuery("delete from UserEntity user where user.id=:id").setParameter("id",id).executeUpdate();
        entityManager.getTransaction().commit();
        return true;
    }

    @Override
    public UserEntity getAccountById(int id) {
        EntityManager entityManager=entityManagerFactory.createEntityManager();
       UserEntity userEntity= (UserEntity) entityManager.createQuery("select u from UserEntity u where u.id=:id").setParameter("id",id).getSingleResult();
        entityManager.close();
        return userEntity;
    }

    @Override
    public boolean updateAccount(UserEntity userEntity) {
        EntityManager entityManager=entityManagerFactory.createEntityManager();
        entityManager.getTransaction().begin();
         entityManager.merge(userEntity);
         entityManager.getTransaction().commit();
        entityManager.close();
        return true;
    }
}
