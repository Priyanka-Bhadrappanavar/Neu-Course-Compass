package com.neu.coursecompass.config;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Component;

import com.neu.coursecompass.model.User;
import com.neu.coursecompass.model.Course;
import com.neu.coursecompass.model.Review;

@Component
public class HibernateConfig {

    @Value("${db.driver}")
    private String dbDriver;
    
    @Value("${db.url}")
    private String dbUrl;
    
    @Value("${db.username}")
    private String dbUsername;
    
    @Value("${db.password}")
    private String dbPassword;
    
    @Value("${hibernate.dialect}")
    private String hibernateDialect;
    
    @Value("${hibernate.show_sql}")
    private String showSql;
    
    @Value("${hibernate.format_sql}")
    private String formatSql;
    
    @Value("${hibernate.hbm2ddl.auto}")
    private String hbm2ddlAuto;
    
    @Value("${hibernate.current_session_context_class}")
    private String currentSessionContextClass;
    
    @Bean
    public SessionFactory sessionFactory() {
        try {
            Configuration configuration = new Configuration();
            
            configuration.setProperty("hibernate.connection.driver_class", dbDriver);
            configuration.setProperty("hibernate.connection.url", dbUrl);
            configuration.setProperty("hibernate.connection.username", dbUsername);
            configuration.setProperty("hibernate.connection.password", dbPassword);
            
            configuration.setProperty("hibernate.dialect", hibernateDialect);
            configuration.setProperty("hibernate.show_sql", showSql);
            configuration.setProperty("hibernate.format_sql", formatSql);
            configuration.setProperty("hibernate.hbm2ddl.auto", hbm2ddlAuto);
            configuration.setProperty("hibernate.current_session_context_class", currentSessionContextClass);
            
            configuration.addAnnotatedClass(User.class);
            configuration.addAnnotatedClass(Course.class);
            configuration.addAnnotatedClass(Review.class);
            
            return configuration.buildSessionFactory();
            
        } catch (Throwable ex) {
            System.err.println("SessionFactory creation failed: " + ex);
            ex.printStackTrace();
            throw new ExceptionInInitializerError(ex);
        }
    }
}