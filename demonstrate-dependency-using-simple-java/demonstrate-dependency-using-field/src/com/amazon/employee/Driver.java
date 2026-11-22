package com.amazon.employee;

public class Driver {

	public static void main(String[] args) {
		
		// creating the dependency object
		Address address = new Address( 
		    "Flat 402, Prestige Shantiniketan",
		    "Whitefield Main Road, Hoodi",
		    "Near Forum Shantiniketan Mall",
		    "Bengaluru",
		    "Karnataka",
		    "560048",
		    "India"
		);
			
		// creating the dependent object	
		Employee employee = new Employee(
			"Alpha", 
			"Beta", 
			"EMP-DEV-106"
		);
		
		// field injection
		// injecting the address object into the Employee object's address field
		// direct access is possible because both classes belong to the same package
		employee.address = address;
		
		employee.displayEmployeeDetails();


	}

}
