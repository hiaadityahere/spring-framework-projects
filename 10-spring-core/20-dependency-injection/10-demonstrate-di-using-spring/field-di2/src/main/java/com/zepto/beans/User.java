package com.zepto.beans;

import org.springframework.beans.factory.annotation.Autowired;

public class User {

	private String userId;
	private String firstName;
	private String lastname;
	
	@Autowired // field injection
	private Order lastOrder;
	
	@Autowired // field injection
	private Address address;

	public User(String userId, String firstName, String lastname) {
		super();
		this.userId = userId;
		this.firstName = firstName;
		this.lastname = lastname;
	}
	
	public void displayUserDetails() {
		System.out.println("User ID: " + userId);
		System.out.println("First Name: " + firstName);
		System.out.println("Last Name: " + lastname);
		System.out.println("Last Order Details: ");
		lastOrder.displayOrderDetails();
		System.out.println("Address: ");
		address.displayAddressDetails();
	}
}
