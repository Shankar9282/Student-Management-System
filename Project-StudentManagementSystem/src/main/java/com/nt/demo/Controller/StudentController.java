package com.nt.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.nt.demo.Entity.Student;
import com.nt.demo.service.StudentService;

@Controller
public class StudentController {

    @Autowired
    private StudentService service;

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @GetMapping("/add")
    public String addPage() {
        return "addStudent";
    }

    @PostMapping("/save")
    public String saveStudent(Student student) {

        service.saveStudent(student);

        return "redirect:/students";
    }

    @GetMapping("/students")
    public String viewStudents(Model model) {

        model.addAttribute(
            "students",
            service.getAllStudents()
        );

        return "viewStudents";
    }
}