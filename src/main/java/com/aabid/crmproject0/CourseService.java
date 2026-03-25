package com.aabid.crmproject0;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class CourseService {

    @Autowired
    private EnrollmentRepository enrollRepo;

    @Autowired
    private CourseRepository courseRepo;


    public List<Course> getAllCourses() {
        return courseRepo.findAll();
    }


    public List<Course> getCoursesByStudent(Long studentId) {

        List<Enrollment> enrollments = enrollRepo.findByStudentId(studentId);

        List<Course> courses = new ArrayList<>();

        for (Enrollment e : enrollments) {
            Course c = courseRepo.findById(e.getCourseId()).orElse(null);
            if (c != null) {
                courses.add(c);
            }
        }

        return courses;
    }

    public Course saveCourse(Course c) {
        return courseRepo.save(c);
    }
    public void deleteCourse(Long id) {
        courseRepo.deleteById(id);
    }
}