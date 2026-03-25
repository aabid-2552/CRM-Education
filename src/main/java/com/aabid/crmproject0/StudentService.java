package com.aabid.crmproject0;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import com.aabid.crmproject0.Student;
import com.aabid.crmproject0.StudentRepository;

@Service
public class StudentService {

    @Autowired
    private StudentRepository repo;

    public Student register(Student s) {
        return repo.save(s);
    }

    public Student login(String email, String password) {
        Student s = repo.findByEmail(email);

        System.out.println("Email: " + email);
        System.out.println("DB Student: " + s);

        if (s != null) {
            System.out.println("DB Password: " + s.getPassword());
        }

        if (s != null && s.getPassword().equals(password)) {
            return s;
        }
        return null;
    }

    public List<Student> getAllStudents() {
        return repo.findAll();
    }
}