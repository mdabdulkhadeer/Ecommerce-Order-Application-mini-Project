package com.user.management.dao;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import com.user.management.entity.UserEntity;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

@Repository
public class UserDao {

    // Log4j2 logger
    private static final Logger logger = LogManager.getLogger(UserDao.class);

    // EntityManager communicates with the database through JPA
    @PersistenceContext
    private EntityManager entityManager;


    // Method 1: Save a new user
    public void saveUser(UserEntity userEntity) {

        logger.info("Saving user into database");

        entityManager.persist(userEntity);

        logger.info("User saved successfully");
    }


    // Method 2: Find user using email
    public UserEntity findByEmail(String email) {

        logger.info("Searching user using email");

        TypedQuery<UserEntity> query = entityManager.createQuery(
                "SELECT u FROM UserEntity u WHERE LOWER(u.email) = :email",
                UserEntity.class);

        query.setParameter("email", email);

        List<UserEntity> users = query.getResultList();

        if (users.isEmpty()) {
            return null;
        }

        return users.get(0);
    }


    // Method 3: Find user using User ID
    public UserEntity findByUserId(String userId) {

        logger.info("Searching user using User ID");

        TypedQuery<UserEntity> query = entityManager.createQuery(
                "SELECT u FROM UserEntity u WHERE u.userId = :userId",
                UserEntity.class);

        query.setParameter("userId", userId);

        List<UserEntity> users = query.getResultList();

        if (users.isEmpty()) {
            return null;
        }

        return users.get(0);
    }


    // Method 4: Update existing user details
    public void updateUser(UserEntity userEntity) {

        logger.info("Updating user information");

        entityManager.merge(userEntity);

        logger.info("User information updated successfully");
    }

}
