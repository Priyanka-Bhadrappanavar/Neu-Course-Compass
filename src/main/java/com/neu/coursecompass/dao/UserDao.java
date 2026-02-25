package com.neu.coursecompass.dao;

import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.neu.coursecompass.model.User;

@Repository
public class UserDao extends DAO {
    
    public void save(User user) {
        try {
            begin();
            getSession().persist(user);
            commit();
            System.out.println("========== User saved: " + user.getEmail() + " ==========");
        } catch (Exception e) {
            rollback();
            System.err.println("Error saving user: " + e.getMessage());
            throw e;
        } finally {
            close();
        }
    }
    
    public User findByEmail(String email) {
        try {
            begin();
            Query<User> query = getSession().createQuery("FROM User WHERE email = :email", User.class);
            query.setParameter("email", email);
            User user = query.uniqueResult();
            commit();
            return user;
        } catch (Exception e) {
            rollback();
            System.err.println("Error finding user: " + e.getMessage());
            throw e;
        } finally {
            close();
        }
    }
}