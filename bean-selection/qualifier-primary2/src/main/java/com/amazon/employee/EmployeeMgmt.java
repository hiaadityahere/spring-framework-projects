package com.amazon.employee;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Component;

@Component
public class EmployeeMgmt {

	@Autowired
	@Qualifier("employee1")
	private Employee employee;
	
	public void displayDetails() {
		System.out.println("EmployeeMgmt.displayDetails() START");
		employee.displayInfo();
		System.out.println("EmployeeMgmt.displayDetails() END");
	}
}
