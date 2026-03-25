package com.aabid.crmproject0;

import org.springframework.data.jpa.repository.JpaRepository;
import com.aabid.crmproject0.Student;

public interface StudentRepository extends JpaRepository<Student, Long> {
    Student findByEmail(String email);
}