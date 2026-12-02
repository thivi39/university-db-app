package com.example.universitydb.repository;

import com.example.universitydb.model.Student;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface StudentRepository extends JpaRepository<Student, Long> {

    // SELECT ... FROM student WHERE student_code = ?
    Optional<Student> findByStudentCode(String studentCode);

    // WHERE LOWER(full_name) LIKE LOWER(?) with a wildcard on each side of the supplied text
    List<Student> findByFullNameContainingIgnoreCase(String text);

    // ORDER BY full_name ASC
    List<Student> findAllByOrderByFullNameAsc();

    // WHERE email = ?  (returns true / false)
    boolean existsByEmail(String email);

    // WHERE email LIKE ? (the parameter starts with a wildcard)
    long countByEmailEndingWith(String domain);
}
