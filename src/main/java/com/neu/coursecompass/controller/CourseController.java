package com.neu.coursecompass.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import com.neu.coursecompass.dao.CourseDao;
import com.neu.coursecompass.dao.ReviewDao;
import com.neu.coursecompass.model.Course;
import com.neu.coursecompass.model.Review;

@Controller
public class CourseController {

    private final CourseDao courseDao;
    private final ReviewDao reviewDao;

    @Autowired
    public CourseController(CourseDao courseDao, ReviewDao reviewDao) {
        this.courseDao = courseDao;
        this.reviewDao = reviewDao;
        System.out.println("========== CourseController initialized ==========");
    }

    @GetMapping("/course/{id}")
    public String viewCourseDetails(@PathVariable("id") Long courseId, Model model) {
        
        Course course = courseDao.findById(courseId);
        if (course == null) {
            return "redirect:/";
        }

        List<Review> reviews = reviewDao.findApprovedByCourseId(courseId);
        
        Double avgRating = reviewDao.getAverageRating(courseId);
        Double avgDifficulty = reviewDao.getAverageDifficulty(courseId);
        Double avgWorkload = reviewDao.getAverageWorkload(courseId);
        Long reviewCount = reviewDao.getReviewCount(courseId);
        Double wouldRetakePercent = reviewDao.getWouldTakeAgainPercentage(courseId);
        
        model.addAttribute("course", course);
        model.addAttribute("reviews", reviews);
        model.addAttribute("avgRating", avgRating);
        model.addAttribute("avgDifficulty", avgDifficulty);
        model.addAttribute("avgWorkload", avgWorkload);
        model.addAttribute("reviewCount", reviewCount);
        model.addAttribute("wouldRetakePercent", wouldRetakePercent);
        
        System.out.println("========== Course: " + course.getCourseCode() + " | Rating: " + avgRating + " ==========");
        return "public-course-detail";
    }
}