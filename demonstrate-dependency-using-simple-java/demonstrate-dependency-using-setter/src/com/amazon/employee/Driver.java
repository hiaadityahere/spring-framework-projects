package com.amazon.employee;

public class Driver {

	public static void main(String[] args) {
		
		Address address = new Address(
		    "Flat 402, Prestige Shantiniketan",
		    "Whitefield Main Road, Hoodi",
		    "Near Forum Shantiniketan Mall",
		    "Bengaluru",
		    "Karnataka",
		    "560048",
		    "India"
		);
		
		
		Employee employee = new Employee("Alpha", "Beta", "EMP-DEV-106");

		// setter injection
		employee.setAddress(address);
		
		System.out.println("===== Employee Details =====");
		employee.displayEmployeeDetails();
	}

}
