package com.neu.coursecompass.dao;

import java.util.List;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.neu.coursecompass.model.Course;

@Repository
public class CourseDao extends DAO {
    
    @SuppressWarnings("unchecked")
    public List<Course> findAll() {
        try {
            begin();
            Query<Course> query = getSession().createQuery("FROM Course ORDER BY courseCode", Course.class);
            List<Course> list = query.list();
            commit();
            return list;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public Course findById(Long id) {
        try {
            begin();
            Course course = getSession().get(Course.class, id);
            commit();
            return course;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    @SuppressWarnings("unchecked")
    public List<Course> searchWithFilters(String keyword, String semester) {
        try {
            begin();
            
            StringBuilder hql = new StringBuilder("FROM Course c WHERE 1=1");
            
            if (keyword != null && !keyword.trim().isEmpty()) {
                hql.append(" AND (c.courseCode LIKE :kw OR c.courseName LIKE :kw OR c.professor LIKE :kw)");
            }
            
            if (semester != null && !semester.trim().isEmpty() && !semester.equals("All")) {
                hql.append(" AND c.semester = :semester");
            }
            
            hql.append(" ORDER BY c.courseCode");
            
            Query<Course> query = getSession().createQuery(hql.toString(), Course.class);
            
            if (keyword != null && !keyword.trim().isEmpty()) {
                query.setParameter("kw", "%" + keyword.trim() + "%");
            }
            
            if (semester != null && !semester.trim().isEmpty() && !semester.equals("All")) {
                query.setParameter("semester", semester);
            }
            
            List<Course> list = query.list();
            commit();
            return list;
            
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public void save(Course course) {
        try {
            begin();
            getSession().persist(course);
            commit();
            System.out.println("========== Course saved: " + course.getCourseCode() + " ==========");
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public void update(Course course) {
        try {
            begin();
            getSession().merge(course);
            commit();
            System.out.println("========== Course updated: " + course.getCourseCode() + " ==========");
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public void delete(Long courseId) {
        try {
            begin();
            Course course = getSession().get(Course.class, courseId);
            if (course != null) {
                getSession().remove(course);
                System.out.println("========== Course deleted ==========");
            }
            commit();
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public Course findByCourseCode(String courseCode) {
        try {
            begin();
            Query<Course> query = getSession().createQuery("FROM Course WHERE courseCode = :code", Course.class);
            query.setParameter("code", courseCode);
            Course course = query.uniqueResult();
            commit();
            return course;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
}