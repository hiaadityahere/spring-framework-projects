package com.amazon.employee;

public class Employee {

	private String firstName;
	private String lastName;
	private String employeeId;
	
	// field injection
	// private Address address; 
	// cannot be accessed directly from Driver.java because it has private access.
	Address address; 
	// default access modifier
	// any class within this same package can access this field directly.  

	public Employee(String firstName, String lastName, String employeeId) {
		super();
		this.firstName = firstName;
		this.lastName = lastName;
		this.employeeId = employeeId;
	}

	public void displayEmployeeDetails() {
		System.out.println("First Name: " + firstName);
		System.out.println("Last Name: " + lastName);
		System.out.println("Employee ID: " + employeeId);
		System.out.println("Address: ");
		address.displayAddressDetails();
	}

}
