package com.aabid.crmproject0;

import org.springframework.data.jpa.repository.JpaRepository;
import com.aabid.crmproject0.Enrollment;
import java.util.List;

public interface EnrollmentRepository extends JpaRepository<Enrollment, Long> {
    List<Enrollment> findByStudentId(Long studentId);
}