package com.neu.coursecompass.controller;

import java.io.ByteArrayOutputStream;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.itextpdf.text.BaseColor;
import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.PageSize;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import com.neu.coursecompass.dao.CourseDao;
import com.neu.coursecompass.dao.ReviewDao;
import com.neu.coursecompass.model.Course;
import com.neu.coursecompass.model.Review;

@Controller
public class PDFController {

    @Autowired
    private CourseDao courseDao;
    
    @Autowired
    private ReviewDao reviewDao;

    // Download ALL courses as PDF catalog
    @GetMapping("/download-courses-pdf")
    public ResponseEntity<byte[]> downloadCoursesCatalog() {
        try {
            System.out.println("========== Generating course catalog PDF ==========");
            
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            Document document = new Document(PageSize.A4.rotate()); // Landscape for wide table
            PdfWriter.getInstance(document, baos);
            
            document.open();
            
            // Title
            Font titleFont = new Font(Font.FontFamily.HELVETICA, 20, Font.BOLD, BaseColor.BLUE);
            Paragraph title = new Paragraph("NORTHEASTERN UNIVERSITY", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);
            
            Font subtitleFont = new Font(Font.FontFamily.HELVETICA, 16, Font.BOLD);
            Paragraph subtitle = new Paragraph("Course Catalog", subtitleFont);
            subtitle.setAlignment(Element.ALIGN_CENTER);
            subtitle.setSpacingAfter(10);
            document.add(subtitle);
            
 
            Paragraph dateP = new Paragraph("Generated: " + java.time.LocalDate.now().toString(), 
                new Font(Font.FontFamily.HELVETICA, 10));
            dateP.setAlignment(Element.ALIGN_RIGHT);
            dateP.setSpacingAfter(20);
            document.add(dateP);
            
            List<Course> courses = courseDao.findAll();
            
            PdfPTable table = new PdfPTable(6);
            table.setWidthPercentage(100);
            table.setWidths(new float[]{1.2f, 3f, 2f, 0.8f, 1.5f, 1.5f});
            
            addTableHeader(table, "Code");
            addTableHeader(table, "Course Name");
            addTableHeader(table, "Professor");
            addTableHeader(table, "Credits");
            addTableHeader(table, "Semester");
            addTableHeader(table, "Prerequisites");
            
            String[] departments = {"INFO", "CSYE", "DAMG", "TELE"};
            
            for (String dept : departments) {
                boolean hasCourses = false;
                
                for (Course course : courses) {
                    if (course.getCourseCode().startsWith(dept)) {
                        if (!hasCourses) {
                            // Department separator
                            PdfPCell deptCell = new PdfPCell(new Phrase(dept + " COURSES", 
                                new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, BaseColor.WHITE)));
                            deptCell.setColspan(6);
                            deptCell.setBackgroundColor(new BaseColor(0, 123, 255));
                            deptCell.setPadding(8);
                            deptCell.setHorizontalAlignment(Element.ALIGN_CENTER);
                            table.addCell(deptCell);
                            hasCourses = true;
                        }
                        
                        Font boldFont = new Font(Font.FontFamily.HELVETICA, 9, Font.BOLD);
                        Font normalFont = new Font(Font.FontFamily.HELVETICA, 9);
                        
                        PdfPCell codeCell = new PdfPCell(new Phrase(course.getCourseCode(), boldFont));
                        codeCell.setPadding(5);
                        table.addCell(codeCell);
                        
                        PdfPCell nameCell = new PdfPCell(new Phrase(course.getCourseName(), normalFont));
                        nameCell.setPadding(5);
                        table.addCell(nameCell);
                        
                        table.addCell(new Phrase(course.getProfessor(), normalFont));
                        table.addCell(new Phrase(String.valueOf(course.getCredits()), normalFont));
                        table.addCell(new Phrase(course.getSemester(), normalFont));
                        table.addCell(new Phrase(course.getPrerequisites(), normalFont));
                    }
                }
            }
            
            document.add(table);
            
            Paragraph footer = new Paragraph("\nTotal Courses: " + courses.size(), 
                new Font(Font.FontFamily.HELVETICA, 10, Font.BOLD));
            footer.setAlignment(Element.ALIGN_CENTER);
            footer.setSpacingBefore(15);
            document.add(footer);
            
            document.close();
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_PDF);
            headers.setContentDispositionFormData("attachment", "NEU-Course-Catalog.pdf");
            
            System.out.println("========== PDF catalog generated successfully ==========");
            
            return ResponseEntity.ok()
                    .headers(headers)
                    .body(baos.toByteArray());
                    
        } catch (Exception e) {
            System.err.println("Error generating PDF: " + e.getMessage());
            e.printStackTrace();
            return ResponseEntity.internalServerError().build();
        }
    }
    
    @GetMapping("/download-course-pdf/{id}")
    public ResponseEntity<byte[]> downloadCoursePDF(@PathVariable("id") Long courseId) {
        try {
            System.out.println("========== Generating course PDF for ID: " + courseId + " ==========");
            
            Course course = courseDao.findById(courseId);
            if (course == null) {
                return ResponseEntity.notFound().build();
            }
            
            List<Review> reviews = reviewDao.findApprovedByCourseId(courseId);
            
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            Document document = new Document(PageSize.A4);
            PdfWriter.getInstance(document, baos);
            
            document.open();
            
            // Course Title
            Font titleFont = new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD, BaseColor.BLUE);
            Paragraph title = new Paragraph(course.getCourseCode() + " - " + course.getCourseName(), titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            title.setSpacingAfter(20);
            document.add(title);
            
            // Course Details Section
            Font sectionFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD);
            Paragraph detailsHeader = new Paragraph("Course Information", sectionFont);
            detailsHeader.setSpacingAfter(10);
            document.add(detailsHeader);
            
            Font labelFont = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD);
            Font valueFont = new Font(Font.FontFamily.HELVETICA, 11);
            
            addInfoLine(document, "Professor: ", course.getProfessor(), labelFont, valueFont);
            addInfoLine(document, "Credits: ", String.valueOf(course.getCredits()), labelFont, valueFont);
            addInfoLine(document, "Semester: ", course.getSemester(), labelFont, valueFont);
            addInfoLine(document, "Prerequisites: ", course.getPrerequisites(), labelFont, valueFont);
            
            Paragraph desc = new Paragraph();
            desc.add(new Phrase("Description: ", labelFont));
            desc.add(new Phrase(course.getDescription(), valueFont));
            desc.setSpacingAfter(20);
            document.add(desc);
            
            // Statistics Section
            if (!reviews.isEmpty()) {
                Double avgRating = reviewDao.getAverageRating(courseId);
                Double avgDiff = reviewDao.getAverageDifficulty(courseId);
                Double avgWork = reviewDao.getAverageWorkload(courseId);
                Double wouldRetake = reviewDao.getWouldTakeAgainPercentage(courseId);
                
                Paragraph statsHeader = new Paragraph("Course Statistics", sectionFont);
                statsHeader.setSpacingBefore(10);
                statsHeader.setSpacingAfter(10);
                document.add(statsHeader);
                
                // Statistics table
                PdfPTable statsTable = new PdfPTable(4);
                statsTable.setWidthPercentage(100);
                statsTable.setSpacingAfter(20);
                
                addStatsCell(statsTable, "Average Rating", String.format("%.1f/5", avgRating));
                addStatsCell(statsTable, "Avg Difficulty", String.format("%.1f/5", avgDiff));
                addStatsCell(statsTable, "Avg Workload", String.format("%.1f/5", avgWork));
                addStatsCell(statsTable, "Would Retake", String.format("%.0f%%", wouldRetake));
                
                document.add(statsTable);
            }
            
            // Reviews Section
            Paragraph reviewsHeader = new Paragraph("Student Reviews (" + reviews.size() + ")", sectionFont);
            reviewsHeader.setSpacingBefore(10);
            reviewsHeader.setSpacingAfter(10);
            document.add(reviewsHeader);
            
            if (reviews.isEmpty()) {
                document.add(new Paragraph("No reviews available yet.", valueFont));
            } else {
                int count = 1;
                for (Review review : reviews) {
                    // Review number
                    Paragraph reviewNum = new Paragraph("Review #" + count, 
                        new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD));
                    reviewNum.setSpacingBefore(10);
                    document.add(reviewNum);
                    
                    // Reviewer info
                    document.add(new Paragraph("By: " + review.getUser().getFirstName() + " " + 
                        review.getUser().getLastName(), valueFont));
                    
                    // Ratings
                    document.add(new Paragraph("Overall: " + review.getRating() + "/5 | Difficulty: " + 
                        review.getDifficulty() + "/5 | Workload: " + review.getWorkload() + "/5", valueFont));
                    
                    // Meta info
                    document.add(new Paragraph("Semester Taken: " + review.getSemesterTaken(), valueFont));
                    document.add(new Paragraph("Would Take Again: " + (review.getWouldTakeAgain() ? "Yes" : "No"), valueFont));
                    
                    // Review text
                    Paragraph reviewText = new Paragraph(review.getReviewText(), valueFont);
                    reviewText.setSpacingBefore(5);
                    reviewText.setSpacingAfter(5);
                    document.add(reviewText);
                    
                    // Separator
                    document.add(new Paragraph("____________________________________________"));
                    
                    count++;
                }
            }
            
            document.close();
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_PDF);
            String filename = course.getCourseCode().replace(" ", "-") + "-Details.pdf";
            headers.setContentDispositionFormData("attachment", filename);
            
            System.out.println("========== Course PDF generated successfully ==========");
            
            return ResponseEntity.ok()
                    .headers(headers)
                    .body(baos.toByteArray());
                    
        } catch (Exception e) {
            System.err.println("Error generating course PDF: " + e.getMessage());
            e.printStackTrace();
            return ResponseEntity.internalServerError().build();
        }
    }
    
    private void addTableHeader(PdfPTable table, String text) {
        Font headerFont = new Font(Font.FontFamily.HELVETICA, 10, Font.BOLD, BaseColor.WHITE);
        PdfPCell header = new PdfPCell(new Phrase(text, headerFont));
        header.setBackgroundColor(new BaseColor(0, 123, 255));
        header.setHorizontalAlignment(Element.ALIGN_CENTER);
        header.setPadding(8);
        table.addCell(header);
    }
    
    private void addInfoLine(Document document, String label, String value, Font labelFont, Font valueFont) throws Exception {
        Paragraph p = new Paragraph();
        p.add(new Phrase(label, labelFont));
        p.add(new Phrase(value, valueFont));
        document.add(p);
    }
    
    private void addStatsCell(PdfPTable table, String label, String value) {
        PdfPCell cell = new PdfPCell();
        cell.setPadding(10);
        cell.setBackgroundColor(new BaseColor(240, 248, 255));
        
        Paragraph p = new Paragraph();
        p.add(new Phrase(label + "\n", new Font(Font.FontFamily.HELVETICA, 9, Font.NORMAL, BaseColor.GRAY)));
        p.add(new Phrase(value, new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD, new BaseColor(0, 123, 255))));
        
        cell.addElement(p);
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);
        table.addCell(cell);
    }
}