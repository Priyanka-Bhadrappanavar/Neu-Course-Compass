package com.neu.coursecompass.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.neu.coursecompass.dao.CourseDao;
import com.neu.coursecompass.dao.ReviewDao;
import com.neu.coursecompass.model.Course;
import com.neu.coursecompass.model.Review;
import com.neu.coursecompass.model.User;
import com.neu.coursecompass.validator.ReviewValidator;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/student")
public class StudentController {

    private final CourseDao courseDao;
    private final ReviewDao reviewDao;
    private final ReviewValidator reviewValidator;

    @Autowired
    public StudentController(CourseDao courseDao, ReviewDao reviewDao, ReviewValidator reviewValidator) {
        this.courseDao = courseDao;
        this.reviewDao = reviewDao;
        this.reviewValidator = reviewValidator;
        System.out.println("========== StudentController initialized ==========");
    }

    @InitBinder("review")
    protected void initBinder(WebDataBinder binder) {
        binder.setValidator(reviewValidator);
    }

    @GetMapping("/submit-review/{courseId}")
    public String showSubmitReviewForm(
            @PathVariable("courseId") Long courseId,
            HttpSession session,
            Model model) {
        
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login.htm?redirect=/course/" + courseId;
        }

        Course course = courseDao.findById(courseId);
        if (course == null) {
            return "redirect:/";
        }

        Review review = new Review();
        model.addAttribute("review", review);
        model.addAttribute("course", course);
        
        return "submit-review";
    }

    @PostMapping("/submit-review/{courseId}")
    public String submitReview(
            @PathVariable("courseId") Long courseId,
            @ModelAttribute("review") @Validated Review review,
            BindingResult errors,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login.htm";
        }

        Course course = courseDao.findById(courseId);
        if (course == null) {
            return "redirect:/";
        }

        if (errors.hasErrors()) {
            model.addAttribute("course", course);
            return "submit-review";
        }

        review.setUser(user);
        review.setCourse(course);
        review.setStatus("PENDING");
        reviewDao.save(review);
        
        System.out.println("========== Review submitted ==========");

        redirectAttributes.addFlashAttribute("message", 
            "Review submitted! It will be visible after admin approval.");
        return "redirect:/student/my-reviews.htm";
    }

    @GetMapping("/my-reviews.htm")
    public String viewMyReviews(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login.htm";
        }

        List<Review> myReviews = reviewDao.findByUserId(user.getId());
        model.addAttribute("reviews", myReviews);
        
        return "my-reviews";
    }
}