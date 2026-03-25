package com.aabid.crmproject0;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.aabid.crmproject0.CourseService;

@Controller
public class CourseController {

    @Autowired
    private CourseService service;

    @GetMapping("/courses")
    public String courses(@RequestParam Long studentId, Model model) {

        model.addAttribute("courses", service.getAllCourses());
        model.addAttribute("studentId", studentId);

        return "courses";
    }
}