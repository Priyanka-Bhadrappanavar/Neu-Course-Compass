package com.neu.coursecompass.validator;

import org.springframework.stereotype.Component;
import org.springframework.validation.Errors;
import org.springframework.validation.Validator;
import com.neu.coursecompass.model.User;

@Component
public class UserValidator implements Validator {

    @Override
    public boolean supports(Class<?> clazz) {
        return User.class.isAssignableFrom(clazz);
    }

    @Override
    public void validate(Object target, Errors errors) {
        User user = (User) target;
        
        java.util.function.Predicate<String> isBlank = s -> (s == null || s.trim().isEmpty());
        
        if (isBlank.test(user.getFirstName())) {
            errors.rejectValue("firstName", "firstName.required", "First name is required");
        } else if (!user.getFirstName().matches("^[A-Z][a-zA-Z]*$")) {
            errors.rejectValue("firstName", "firstName.invalid", "First name must start with capital letter");
        }
        
        if (isBlank.test(user.getLastName())) {
            errors.rejectValue("lastName", "lastName.required", "Last name is required");
        } else if (!user.getLastName().matches("^[A-Z][a-zA-Z]*$")) {
            errors.rejectValue("lastName", "lastName.invalid", "Last name must start with capital letter");
        }
        
        if (isBlank.test(user.getEmail())) {
            errors.rejectValue("email", "email.required", "Email is required");
        } else if (!user.getEmail().matches("^[a-z]+\\.[a-z]@northeastern\\.edu$")) {
            errors.rejectValue("email", "email.invalid", 
                "Email must be: firstname.l@northeastern.edu");
        }
        
        if (isBlank.test(user.getPassword())) {
            errors.rejectValue("password", "password.required", "Password is required");
        } else if (user.getPassword().length() < 6) {
            errors.rejectValue("password", "password.length", "Password must be at least 6 characters");
        }
        
        if (isBlank.test(user.getConfirmPassword())) {
            errors.rejectValue("confirmPassword", "confirmPassword.required", "Please confirm password");
        } else if (!user.getPassword().equals(user.getConfirmPassword())) {
            errors.rejectValue("confirmPassword", "confirmPassword.mismatch", "Passwords do not match");
        }
        
        if (isBlank.test(user.getRole())) {
            errors.rejectValue("role", "role.required", "Please select a role");
        }
    }
}