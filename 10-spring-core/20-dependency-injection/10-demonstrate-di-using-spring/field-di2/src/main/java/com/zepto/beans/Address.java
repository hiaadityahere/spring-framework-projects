package com.zepto.beans;

public class Address {

	private String city;
	private String country;

	public Address(String city, String country) {
		super();
		this.city = city;
		this.country = country;
	}

	public void displayAddressDetails() {
		System.out.println("City: " + city);
		System.out.println("Country: " + country);
	}
}
