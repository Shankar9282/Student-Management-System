package com.nt.demo.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.nt.demo.Entity.Student;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

   
    List<Student> findByCourse(String course);

    // Find student by email
    Optional<Student> findByEmail(String email);

    // Search by name (case-insensitive, partial match)
    List<Student> findByNameContainingIgnoreCase(String name);
    
    List<Student> findAllByOrderByIdAsc();
}