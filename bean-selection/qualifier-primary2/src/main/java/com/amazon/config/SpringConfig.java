package com.amazon.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;

import com.amazon.employee.Employee;

@Configuration
@ComponentScan(basePackages = "com.amazon")
public class SpringConfig {

	@Bean("employee1")
	public Employee employee1() {
		Employee employee = new Employee("Alpha", "Beta");
		return employee;
	}
	
	@Bean("employee2")
	@Primary
	public Employee employee2() {
		Employee employee = new Employee("Charlie", "Delta");
		return employee;
	}
}
