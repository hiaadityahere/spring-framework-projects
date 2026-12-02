package com.zoho.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.zoho.model.Employee;

@Controller
public class EmployeeController {

	@PostMapping("registerUser")
	public String registerUser(@ModelAttribute Employee employee, Model model) {
		
		model.addAttribute("fullName", employee.getFullName());
		model.addAttribute("department", employee.getDepartment());
		model.addAttribute("doj", employee.getDoj());
		model.addAttribute("salary", employee.getSalary());
		model.addAttribute("workLocation", employee.getWorkLocation());
		return "user-registration";
	}
}
