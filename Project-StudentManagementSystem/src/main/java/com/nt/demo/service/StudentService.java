package com.nt.demo.service;



import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nt.demo.Entity.Student;
import com.nt.demo.repository.StudentRepository;

@Service
public class StudentService {

    private final StudentRepository studentRepository;

    @Autowired
    public StudentService(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }

    // ── Save / Update ─────────────────────────────────────────
    public Student saveStudent(Student student) {
        return studentRepository.save(student);
    }

    // ── Get All ───────────────────────────────────────────────
    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    // ── Get By ID ─────────────────────────────────────────────
    public Student getStudentById(Long id) {
        Optional<Student> optional = studentRepository.findById(id);
        if (optional.isPresent()) {
            return optional.get();
        }
        throw new RuntimeException("Student not found with ID: " + id);
    }

    // ── Search by Name ────────────────────────────────────────
    public List<Student> searchByName(String name) {
        return studentRepository.findByNameContainingIgnoreCase(name);
    }

    // ── Get By Course ─────────────────────────────────────────
    public List<Student> getStudentsByCourse(String course) {
        return studentRepository.findByCourse(course);
    }

    // ── Count ─────────────────────────────────────────────────
    public long countStudents() {
        return studentRepository.count();
    }

    // ── Delete ────────────────────────────────────────────────
    public void deleteStudent(Long id) {
        if (!studentRepository.existsById(id)) {
            throw new RuntimeException("Cannot delete. Student not found with ID: " + id);
        }
        studentRepository.deleteById(id);
    }
}