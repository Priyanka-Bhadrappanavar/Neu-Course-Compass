package com.neu.coursecompass.validator;

import org.springframework.stereotype.Component;
import org.springframework.validation.Errors;
import org.springframework.validation.Validator;
import com.neu.coursecompass.model.Review;

@Component
public class ReviewValidator implements Validator {

    @Override
    public boolean supports(Class<?> clazz) {
        return Review.class.isAssignableFrom(clazz);
    }

    @Override
    public void validate(Object target, Errors errors) {
        Review review = (Review) target;
        
        java.util.function.Predicate<String> isBlank = s -> (s == null || s.trim().isEmpty());
        
        if (review.getRating() == null) {
            errors.rejectValue("rating", "rating.required", "Overall rating is required");
        } else if (review.getRating() < 1 || review.getRating() > 5) {
            errors.rejectValue("rating", "rating.range", "Rating must be between 1 and 5");
        }
        
        if (review.getDifficulty() == null) {
            errors.rejectValue("difficulty", "difficulty.required", "Difficulty rating is required");
        } else if (review.getDifficulty() < 1 || review.getDifficulty() > 5) {
            errors.rejectValue("difficulty", "difficulty.range", "Difficulty must be between 1 and 5");
        }
        
        if (review.getWorkload() == null) {
            errors.rejectValue("workload", "workload.required", "Workload rating is required");
        } else if (review.getWorkload() < 1 || review.getWorkload() > 5) {
            errors.rejectValue("workload", "workload.range", "Workload must be between 1 and 5");
        }
        
        if (isBlank.test(review.getReviewText())) {
            errors.rejectValue("reviewText", "reviewText.required", "Review text is required");
        } else if (review.getReviewText().trim().length() < 25) {
            errors.rejectValue("reviewText", "reviewText.length", 
                "Review must be at least 25 characters (current: " + review.getReviewText().trim().length() + ")");
        }
        
        if (isBlank.test(review.getSemesterTaken())) {
            errors.rejectValue("semesterTaken", "semesterTaken.required", "Semester is required");
        }
        
        if (review.getWouldTakeAgain() == null) {
            errors.rejectValue("wouldTakeAgain", "wouldTakeAgain.required", 
                "Please indicate if you would take this course again");
        }
    }
}