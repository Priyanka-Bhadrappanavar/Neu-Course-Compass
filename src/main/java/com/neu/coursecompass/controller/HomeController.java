package com.neu.coursecompass.controller;

import java.util.List;
import java.util.HashMap;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.neu.coursecompass.dao.CourseDao;
import com.neu.coursecompass.dao.ReviewDao;
import com.neu.coursecompass.model.Course;
import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController {

    @Autowired
    private CourseDao courseDao;
    @Autowired
    private ReviewDao reviewDao;

    @GetMapping("/")
    public String home(
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "semester", required = false) String semester,
            Model model) {
        
        List<Course> courses;
        
        boolean hasFilters = (keyword != null && !keyword.trim().isEmpty()) || 
                            (semester != null && !semester.trim().isEmpty() && !semester.equals("All"));
        
        if (hasFilters) {
            courses = courseDao.searchWithFilters(keyword, semester);
        } else {
            courses = courseDao.findAll();
        }
        
        java.util.Map<Long, Double> ratingMap = new java.util.HashMap<>();
        java.util.Map<Long, Long> countMap = new java.util.HashMap<>();
        
        for (Course course : courses) {
            Double avgRating = reviewDao.getAverageRating(course.getId());
            Long reviewCount = reviewDao.getReviewCount(course.getId());
            
            ratingMap.put(course.getId(), avgRating);
            countMap.put(course.getId(), reviewCount);
        }
        
        model.addAttribute("courses", courses);
        model.addAttribute("ratingMap", ratingMap);
        model.addAttribute("countMap", countMap);
        
        return "index";
    }
    
    @GetMapping("/logout.htm")
    public String logout(HttpSession session) {
        session.invalidate();
        System.out.println("========== User logged out ==========");
        return "redirect:/";
    }
}