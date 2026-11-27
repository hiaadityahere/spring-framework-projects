package com.amazon.employee;

public class Employee {

	private String firstName;
	private String lastName;

	public Employee(String firstName, String lastName) {
		super();
		this.firstName = firstName;
		this.lastName = lastName;
	}
	
	public void displayInfo() {
		System.out.println("Employee Details: "
			+ "\n=================================="
			+ "\n\tFirst Name: " + firstName
			+ "\n\tLast Name: " + lastName
			+ "\n=================================="
		);
	}

}
