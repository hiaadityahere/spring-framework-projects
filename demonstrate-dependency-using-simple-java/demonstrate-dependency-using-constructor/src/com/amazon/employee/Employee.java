package com.amazon.employee;

public class Employee {

	private String firstName;
	private String lastName;
	private String employeeId;
	private Address address;

	// constructor Injection
	public Employee(String firstName, String lastName, String employeeId, Address address) {
		super();
		this.firstName = firstName;
		this.lastName = lastName;
		this.employeeId = employeeId;
		this.address = address;
	}

	public void displayEmployeeDetails() {
		System.out.println("First Name: " + firstName);
		System.out.println("Last Name: " + lastName);
		System.out.println("Employee ID: " + employeeId);
		System.out.println("Address: ");
		address.displayAddressDetails();
	}
	
}
