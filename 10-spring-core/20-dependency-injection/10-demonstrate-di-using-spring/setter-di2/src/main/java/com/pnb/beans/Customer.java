package com.pnb.beans;

public class Customer {

	private String firstName;
	private String lastName;
	
	private BankAccount bankAccount; // Has-A

	public Customer(String firstName, String lastName) {
		super();
		this.firstName = firstName;
		this.lastName = lastName;
	}

	// setter injection
	public void setBankAccount(BankAccount bankAccount) {
		this.bankAccount = bankAccount;
	}
	
	public void displayCustomerDetails() {
		System.out.println("First Name: " + firstName);
		System.out.println("Last Name: " + lastName); 
		System.out.println("Account Details: ");
		bankAccount.displayAccountDetails();
	}
	
}
