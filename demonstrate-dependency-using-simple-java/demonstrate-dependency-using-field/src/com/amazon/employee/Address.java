package com.amazon.employee;

public class Address {

	private String line1;
	private String line2;
	private String landmark;
	private String city;
	private String state;
	private String pincode;
	private String country;
	
	public Address(String line1, String line2, String landmark, String city, String state, String pincode,
			String country) {
		super();
		this.line1 = line1;
		this.line2 = line2;
		this.landmark = landmark;
		this.city = city;
		this.state = state;
		this.pincode = pincode;
		this.country = country;
	}
	
	public void displayAddressDetails() {
		System.out.println("\tLine1: " + line1);
		System.out.println("\tLine2: " + line2);
		System.out.println("\tLandmark: " + landmark);
		System.out.println("\tCity: " + city);
		System.out.println("\tState: " + state);
		System.out.println("\tPincode: " + pincode);
		System.out.println("\tCountry: " + country);
	}
}
