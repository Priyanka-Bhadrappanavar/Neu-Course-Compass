package com.neu.coursecompass.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;

public abstract class DAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    protected Session getSession() {
        return sessionFactory.getCurrentSession();
    }
    
    protected void begin() {
        getSession().beginTransaction();
    }
    
    protected void commit() {
        getSession().getTransaction().commit();
    }
    
    protected void rollback() {
        if (getSession().getTransaction().isActive()) {
            getSession().getTransaction().rollback();
        }
    }
    
    protected void close() {
        if (getSession().isOpen()) {
            getSession().close();
        }
    }
}