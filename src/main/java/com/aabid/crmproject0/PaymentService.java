package com.aabid.crmproject0;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.aabid.crmproject0.*;
import com.aabid.crmproject0.*;

@Service
public class PaymentService {

    @Autowired
    private PaymentRepository paymentRepo;

    @Autowired
    private EnrollmentRepository enrollRepo;

    public void processPayment(Long studentId, Long courseId, double amount) {

        Payment p = new Payment();
        p.setStudentId(studentId);
        p.setCourseId(courseId);
        p.setAmount(amount);
        p.setStatus("SUCCESS");

        paymentRepo.save(p);

        Enrollment e = new Enrollment();
        e.setStudentId(studentId);
        e.setCourseId(courseId);

        enrollRepo.save(e);
    }
}