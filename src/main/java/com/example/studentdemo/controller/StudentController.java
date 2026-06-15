package com.example.studentdemo.controller;

import com.example.studentdemo.model.Student;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

/**
 * Handles the student form: shows an empty form, validates the submission,
 * and displays the entered details.
 */
@Controller
public class StudentController {

    /** Show the empty form. Mapped both to "/" and "/student". */
    @GetMapping({"/", "/student"})
    public String showForm(Model model) {
        model.addAttribute("student", new Student());
        return "studentForm";
    }

    /** Handle the submitted form. Re-show the form on validation errors. */
    @PostMapping("/student")
    public String submitForm(@Valid @ModelAttribute("student") Student student,
                             BindingResult result) {
        if (result.hasErrors()) {
            return "studentForm";
        }
        return "studentDetails";
    }
}
