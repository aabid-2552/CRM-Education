package com.aabid.crmproject0;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.aabid.crmproject0.Student;
import com.aabid.crmproject0.StudentService;

@Controller
public class AuthController {

    @Autowired
    private StudentService service;

    @Autowired
    private CourseService courseService;

    @GetMapping("/")
    public String home() {
        return "login";
    }

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(Student s) {
        service.register(s);
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        Model model) {

        Student s = service.login(email, password);

        if (s != null) {
            model.addAttribute("student", s);
            return "dashboard";
        }
        return "login";
    }

    // 🔥 YE ADD KARNA THA
    @GetMapping("/dashboard")
    public String dashboard() {
        return "dashboard";
    }
    @GetMapping("/my-courses")
    public String myCourses(@RequestParam Long studentId, Model model) {

        model.addAttribute("courses", courseService.getCoursesByStudent(studentId));

        return "my-courses";
    }
}