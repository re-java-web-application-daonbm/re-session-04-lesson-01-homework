package com.re.studenthubapp.controller;

import com.re.studenthubapp.model.Student;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/")
public class StudentController {
    private final List<Student> students;

    public StudentController() {
        students = new ArrayList<>();
        students.add(new Student(1, "Alice", 18, 8));
        students.add(new Student(2, "Bob", 20, 9));
        students.add(new Student(3, "Charlie", 19, 7));
    }

    @RequestMapping(value = "/students", method = RequestMethod.GET)
    public String getStudentList(Model model) {
        model.addAttribute("students", students);
        return "student/student-list";
    }
}
