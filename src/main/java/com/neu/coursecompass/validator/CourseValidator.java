package com.neu.coursecompass.validator;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.validation.Errors;
import org.springframework.validation.Validator;
import com.neu.coursecompass.dao.CourseDao;
import com.neu.coursecompass.model.Course;

@Component
public class CourseValidator implements Validator {

    @Autowired
    private CourseDao courseDao;

    @Override
    public boolean supports(Class<?> clazz) {
        return Course.class.isAssignableFrom(clazz);
    }

    @Override
    public void validate(Object target, Errors errors) {
        Course course = (Course) target;
        
        java.util.function.Predicate<String> isBlank = s -> (s == null || s.trim().isEmpty());
        
        if (isBlank.test(course.getCourseCode())) {
            errors.rejectValue("courseCode", "courseCode.required", "Course code is required");
        } else if (!course.getCourseCode().matches("^[A-Z]{4}\\s\\d{4}$")) {
            errors.rejectValue("courseCode", "courseCode.invalid", 
                "Format: DEPT #### (e.g., INFO 6250)");
        }
        
        if (isBlank.test(course.getCourseName())) {
            errors.rejectValue("courseName", "courseName.required", "Course name is required");
        }
        
        if (isBlank.test(course.getDescription())) {
            errors.rejectValue("description", "description.required", "Description is required");
        } else if (course.getDescription().length() < 20) {
            errors.rejectValue("description", "description.length", 
                "Description must be at least 20 characters");
        }
        
        if (isBlank.test(course.getProfessor())) {
            errors.rejectValue("professor", "professor.required", "Professor is required");
        }
        
        if (course.getCredits() == null) {
            errors.rejectValue("credits", "credits.required", "Credits are required");
        } else if (course.getCredits() < 1 || course.getCredits() > 4) {
            errors.rejectValue("credits", "credits.range", "Credits must be 1-4");
        }
        
        if (isBlank.test(course.getSemester())) {
            errors.rejectValue("semester", "semester.required", "Semester is required");
        }
        
        if (isBlank.test(course.getPrerequisites())) {
            errors.rejectValue("prerequisites", "prerequisites.required", 
                "Prerequisites required (use 'None' if no prerequisites)");
        }
    }
    
    public void validateForAdd(Course course, Errors errors) {
        validate(course, errors);
        
        if (!errors.hasFieldErrors("courseCode")) {
            Course existing = courseDao.findByCourseCode(course.getCourseCode());
            if (existing != null) {
                errors.rejectValue("courseCode", "courseCode.duplicate", "Course code already exists");
            }
        }
    }
}