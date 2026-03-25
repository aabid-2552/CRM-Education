package com.aabid.crmproject0;

import org.springframework.data.jpa.repository.JpaRepository;
import com.aabid.crmproject0.Payment;

public interface PaymentRepository extends JpaRepository<Payment, Long> {}