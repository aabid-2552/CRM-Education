package com.aabid.crmproject0;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import com.aabid.crmproject0.PaymentService;

@Controller
public class PaymentController {

    @Autowired
    private PaymentService service;

    @PostMapping("/pay")
    public String pay(@RequestParam Long studentId,
                      @RequestParam Long courseId,
                      @RequestParam double amount) {

        System.out.println("StudentId: " + studentId);
        System.out.println("CourseId: " + courseId);

        service.processPayment(studentId, courseId, amount);

        return "redirect:/my-courses?studentId=" + studentId;
    }
}