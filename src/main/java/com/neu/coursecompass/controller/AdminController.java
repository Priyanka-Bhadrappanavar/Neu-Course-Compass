package com.neu.coursecompass.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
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
import com.neu.coursecompass.validator.CourseValidator;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final ReviewDao reviewDao;
    private final CourseDao courseDao;
    private final CourseValidator courseValidator;

    @Autowired
    public AdminController(ReviewDao reviewDao, CourseDao courseDao, CourseValidator courseValidator) {
        this.reviewDao = reviewDao;
        this.courseDao = courseDao;
        this.courseValidator = courseValidator;
        System.out.println("========== AdminController initialized ==========");
    }

    @InitBinder("course")
    protected void initBinder(WebDataBinder binder) {
        binder.setValidator(courseValidator);
    }

    @GetMapping("/pending-reviews.htm")
    public String viewPendingReviews(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        List<Review> pendingReviews = reviewDao.findPendingReviews();
        

        List<Course> allCourses = courseDao.findAll();
        Long totalReviews = reviewDao.countAll();
        Long approvedCount = reviewDao.countApproved();
        Long rejectedCount = reviewDao.countRejected();
        
        model.addAttribute("reviews", pendingReviews);
        model.addAttribute("totalCourses", allCourses.size());
        model.addAttribute("totalReviews", totalReviews);
        model.addAttribute("pendingCount", pendingReviews.size());
        model.addAttribute("approvedCount", approvedCount);
        model.addAttribute("rejectedCount", rejectedCount);
        
        System.out.println("========== Admin stats: " + allCourses.size() + " courses, " + totalReviews + " reviews ==========");
        return "pending-reviews";
    }

    @PostMapping("/approve-review/{id}")
    public String approveReview(
            @PathVariable("id") Long reviewId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        reviewDao.updateStatus(reviewId, "APPROVED");
        redirectAttributes.addFlashAttribute("message", "Review approved!");
        return "redirect:/admin/pending-reviews.htm";
    }

    @PostMapping("/reject-review/{id}")
    public String rejectReview(
            @PathVariable("id") Long reviewId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        reviewDao.updateStatus(reviewId, "REJECTED");
        redirectAttributes.addFlashAttribute("message", "Review rejected.");
        return "redirect:/admin/pending-reviews.htm";
    }

    @GetMapping("/manage-courses.htm")
    public String manageCourses(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        List<Course> allCourses = courseDao.findAll();
        Long totalReviews = reviewDao.countAll();
        Long approvedReviews = reviewDao.countApproved();
        
        model.addAttribute("courses", allCourses);
        model.addAttribute("totalCourses", allCourses.size());
        model.addAttribute("totalReviews", totalReviews);
        model.addAttribute("approvedReviews", approvedReviews);
        
        return "manage-courses";
    }

    @GetMapping("/add-course.htm")
    public String showAddCourseForm(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        model.addAttribute("course", new Course());
        return "add-course";
    }

    @PostMapping("/add-course.htm")
    public String addCourse(
            @ModelAttribute("course") Course course,
            BindingResult errors,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        courseValidator.validateForAdd(course, errors);
        
        if (errors.hasErrors()) {
            return "add-course";
        }

        courseDao.save(course);
        redirectAttributes.addFlashAttribute("message", "Course added successfully!");
        return "redirect:/admin/manage-courses.htm";
    }

    @GetMapping("/edit-course/{id}")
    public String showEditCourseForm(
            @PathVariable("id") Long courseId,
            HttpSession session,
            Model model) {
        
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        Course course = courseDao.findById(courseId);
        if (course == null) {
            return "redirect:/admin/manage-courses.htm";
        }

        model.addAttribute("course", course);
        return "edit-course";
    }

    @PostMapping("/edit-course/{id}")
    public String updateCourse(
            @PathVariable("id") Long courseId,
            @ModelAttribute("course") Course course,
            BindingResult errors,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        courseValidator.validate(course, errors);

        if (errors.hasErrors()) {
            return "edit-course";
        }

        course.setId(courseId);
        courseDao.update(course);
        
        redirectAttributes.addFlashAttribute("message", "Course updated!");
        return "redirect:/admin/manage-courses.htm";
    }

    @PostMapping("/delete-course/{id}")
    public String deleteCourse(
            @PathVariable("id") Long courseId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/login.htm";
        }

        try {
            List<Review> courseReviews = reviewDao.findAllByCourseId(courseId);
            
            for (Review review : courseReviews) {
                reviewDao.delete(review.getId());
            }
            
            courseDao.delete(courseId);
            
            if (courseReviews.isEmpty()) {
                redirectAttributes.addFlashAttribute("message", "Course deleted!");
            } else {
                redirectAttributes.addFlashAttribute("message", 
                    "Course deleted! (Also deleted " + courseReviews.size() + " review(s))");
            }
            
        } catch (Exception e) {
            System.err.println("Error deleting: " + e.getMessage());
            redirectAttributes.addFlashAttribute("error", "Error deleting course");
        }
        
        return "redirect:/admin/manage-courses.htm";
    }
}