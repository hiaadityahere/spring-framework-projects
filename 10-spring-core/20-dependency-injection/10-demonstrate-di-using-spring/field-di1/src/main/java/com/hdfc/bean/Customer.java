package com.hdfc.bean;

import org.springframework.beans.factory.annotation.Autowired;

public class Customer {

	private String firstName;
	private String lastName;

	@Autowired // field injection
	private BankAccount bankAccount; // Has-A

	public Customer(String firstName, String lastName) {
		super();
		this.firstName = firstName;
		this.lastName = lastName;
	}

	public void displayCustomerDetails() {
		System.out.println("First Name: " + firstName);
		System.out.println("Last Name: " + lastName);
		System.out.println("Account Details: ");
		bankAccount.displayAccountDetails();
	}

}
