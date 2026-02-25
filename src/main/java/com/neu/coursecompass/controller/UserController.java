package com.neu.coursecompass.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import com.neu.coursecompass.dao.UserDao;
import com.neu.coursecompass.model.User;
import com.neu.coursecompass.validator.UserValidator;
import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

    private final UserValidator userValidator;
    private final UserDao userDao;

    @Autowired
    public UserController(UserValidator userValidator, UserDao userDao) {
        this.userValidator = userValidator;
        this.userDao = userDao;
        System.out.println("========== UserController initialized ==========");
    }

    @InitBinder("user")
    protected void initBinder(WebDataBinder binder) {
        binder.setValidator(userValidator);
    }

    @GetMapping("/register.htm")
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }

    @PostMapping("/register.htm")
    public ModelAndView registerUser(
            @ModelAttribute("user") @Validated User user,
            BindingResult errors) {

        User existingUser = userDao.findByEmail(user.getEmail());
        if (existingUser != null) {
            errors.rejectValue("email", "email.exists", "This email is already registered");
        }

        if (errors.hasErrors()) {
            return new ModelAndView("register");
        }

        userDao.save(user);
        System.out.println("========== User registered: " + user.getEmail() + " ==========");
        
        return new ModelAndView("redirect:/login.htm?message=Registration successful! Please login.");
    }

    @GetMapping("/login.htm")
    public String showLoginForm() {
        return "login";
    }

    @PostMapping("/login.htm")
    public String loginUser(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam(value = "redirect", required = false) String redirectUrl,
            HttpSession session,
            Model model) {

        System.out.println("========== Login attempt: " + email + " ==========");

        if (email == null || email.trim().isEmpty()) {
            model.addAttribute("error", "Email is required");
            return "login";
        }

        if (!email.matches("^[a-z]+\\.[a-z]@northeastern\\.edu$")) {
            model.addAttribute("error", "Invalid email format");
            return "login";
        }

        if (password == null || password.trim().isEmpty()) {
            model.addAttribute("error", "Password is required");
            return "login";
        }

        User user = userDao.findByEmail(email);

        if (user == null) {
            System.out.println("Login failed: Email not found");
            model.addAttribute("error", "No account found with this email");
            return "login";
        }

        if (!user.getPassword().equals(password)) {
            System.out.println("Login failed: Incorrect password");
            model.addAttribute("error", "Incorrect password");
            return "login";
        }

        session.setAttribute("loggedInUser", user);
        System.out.println("========== Login successful: " + user.getRole() + " ==========");

        if (redirectUrl != null && !redirectUrl.trim().isEmpty()) {
            return "redirect:" + redirectUrl;
        }

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            return "redirect:/admin/pending-reviews.htm";
        } else {
            return "redirect:/";
        }
    }
}