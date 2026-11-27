package com.flipkart.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.flipkart.beans.Address;
import com.flipkart.beans.Employee;

@Configuration
public class SpringConfig {

	@Bean
	public Address address() {
		Address address = new Address("25th Main", "16th Cross", "Near Watertank", "Bengaluru", "5600XX", "India");
		return address;
	}
	
	@Bean
	public Employee employee() {
		Employee employee = new Employee("Alpha", "Beta", "E-123");
		employee.setAddress(address());
		return employee;
	}
}
