package com.sbi.beans;

public class Customer {

	private String firstName;
	private String lastName;
	
	private BankAccount bankAccount; // Has-A

	// Injecting Dependency using Constructor
	public Customer(String firstName, String lastName, BankAccount bankAccount) {
		super();
		this.firstName = firstName;
		this.lastName = lastName;
		this.bankAccount = bankAccount;
	}
	
	public void displayCustomerDetails() {
		System.out.println("First Name: " + firstName);
		System.out.println("Last Name: " + lastName);
		bankAccount.displayBankDetails();
	}
	
}
