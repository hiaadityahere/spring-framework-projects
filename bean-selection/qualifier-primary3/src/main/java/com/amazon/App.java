package com.amazon;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.amazon.config.SpringConfig;
import com.amazon.employee.EmployeeService;

public class App {
	public static void main(String[] args) {
		AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
		
		EmployeeService employeeService = context.getBean(EmployeeService.class);
		employeeService.paySalary();
		
		context.close();
	}
}
