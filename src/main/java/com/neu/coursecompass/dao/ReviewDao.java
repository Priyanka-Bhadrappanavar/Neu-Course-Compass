package com.neu.coursecompass.dao;

import java.util.List;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.neu.coursecompass.model.Review;

@Repository
public class ReviewDao extends DAO {
    
    public void save(Review review) {
        try {
            begin();
            getSession().persist(review);
            commit();
            System.out.println("========== Review saved ==========");
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    @SuppressWarnings("unchecked")
    public List<Review> findApprovedByCourseId(Long courseId) {
        try {
            begin();
            Query<Review> query = getSession().createQuery(
                "FROM Review r WHERE r.course.id = :courseId AND r.status = 'APPROVED' ORDER BY r.createdAt DESC", 
                Review.class);
            query.setParameter("courseId", courseId);
            List<Review> list = query.list();
            commit();
            return list;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    @SuppressWarnings("unchecked")
    public List<Review> findPendingReviews() {
        try {
            begin();
            Query<Review> query = getSession().createQuery(
                "FROM Review r WHERE r.status = 'PENDING' ORDER BY r.createdAt DESC", 
                Review.class);
            List<Review> list = query.list();
            commit();
            return list;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    @SuppressWarnings("unchecked")
    public List<Review> findByUserId(Integer userId) {
        try {
            begin();
            Query<Review> query = getSession().createQuery(
                "FROM Review r WHERE r.user.id = :userId ORDER BY r.createdAt DESC", 
                Review.class);
            query.setParameter("userId", userId);
            List<Review> list = query.list();
            commit();
            return list;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    @SuppressWarnings("unchecked")
    public List<Review> findAllByCourseId(Long courseId) {
        try {
            begin();
            Query<Review> query = getSession().createQuery(
                "FROM Review r WHERE r.course.id = :courseId", 
                Review.class);
            query.setParameter("courseId", courseId);
            List<Review> list = query.list();
            commit();
            return list;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public void updateStatus(Long reviewId, String status) {
        try {
            begin();
            Review review = getSession().get(Review.class, reviewId);
            if (review != null) {
                review.setStatus(status);
                getSession().merge(review);
            }
            commit();
            System.out.println("========== Review status updated to: " + status + " ==========");
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public void delete(Long reviewId) {
        try {
            begin();
            Review review = getSession().get(Review.class, reviewId);
            if (review != null) {
                getSession().remove(review);
                System.out.println("========== Review deleted ==========");
            }
            commit();
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    public Double getAverageRating(Long courseId) {
        try {
            begin();
            Query<Double> query = getSession().createQuery(
                "SELECT AVG(r.rating) FROM Review r WHERE r.course.id = :courseId AND r.status = 'APPROVED'", 
                Double.class);
            query.setParameter("courseId", courseId);
            Double avg = query.uniqueResult();
            commit();
            return avg != null ? avg : 0.0;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }

    public Double getAverageDifficulty(Long courseId) {
        try {
            begin();
            Query<Double> query = getSession().createQuery(
                "SELECT AVG(r.difficulty) FROM Review r WHERE r.course.id = :courseId AND r.status = 'APPROVED'", 
                Double.class);
            query.setParameter("courseId", courseId);
            Double avg = query.uniqueResult();
            commit();
            return avg != null ? avg : 0.0;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }

    public Double getAverageWorkload(Long courseId) {
        try {
            begin();
            Query<Double> query = getSession().createQuery(
                "SELECT AVG(r.workload) FROM Review r WHERE r.course.id = :courseId AND r.status = 'APPROVED'", 
                Double.class);
            query.setParameter("courseId", courseId);
            Double avg = query.uniqueResult();
            commit();
            return avg != null ? avg : 0.0;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }

    public Long getReviewCount(Long courseId) {
        try {
            begin();
            Query<Long> query = getSession().createQuery(
                "SELECT COUNT(r) FROM Review r WHERE r.course.id = :courseId AND r.status = 'APPROVED'", 
                Long.class);
            query.setParameter("courseId", courseId);
            Long count = query.uniqueResult();
            commit();
            return count != null ? count : 0L;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }

    public Double getWouldTakeAgainPercentage(Long courseId) {
        try {
            begin();
            
            Query<Long> totalQuery = getSession().createQuery(
                "SELECT COUNT(r) FROM Review r WHERE r.course.id = :courseId AND r.status = 'APPROVED'", 
                Long.class);
            totalQuery.setParameter("courseId", courseId);
            Long total = totalQuery.uniqueResult();
            
            if (total == null || total == 0) {
                commit();
                return 0.0;
            }
            
            Query<Long> yesQuery = getSession().createQuery(
                "SELECT COUNT(r) FROM Review r WHERE r.course.id = :courseId AND r.status = 'APPROVED' AND r.wouldTakeAgain = true", 
                Long.class);
            yesQuery.setParameter("courseId", courseId);
            Long yesCount = yesQuery.uniqueResult();
            
            commit();
            return (yesCount != null && total > 0) ? (yesCount * 100.0 / total) : 0.0;
            
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
    @SuppressWarnings("unchecked")
    public Long countAll() {
        try {
            begin();
            Query<Long> query = getSession().createQuery("SELECT COUNT(r) FROM Review r", Long.class);
            Long count = query.uniqueResult();
            commit();
            return count != null ? count : 0L;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }

    public Long countApproved() {
        try {
            begin();
            Query<Long> query = getSession().createQuery(
                "SELECT COUNT(r) FROM Review r WHERE r.status = 'APPROVED'", Long.class);
            Long count = query.uniqueResult();
            commit();
            return count != null ? count : 0L;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }

    public Long countRejected() {
        try {
            begin();
            Query<Long> query = getSession().createQuery(
                "SELECT COUNT(r) FROM Review r WHERE r.status = 'REJECTED'", Long.class);
            Long count = query.uniqueResult();
            commit();
            return count != null ? count : 0L;
        } catch (Exception e) {
            rollback();
            throw e;
        } finally {
            close();
        }
    }
    
}