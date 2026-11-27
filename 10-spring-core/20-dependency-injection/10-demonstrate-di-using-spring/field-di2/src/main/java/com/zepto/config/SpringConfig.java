package com.zepto.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.zepto.beans.Address;
import com.zepto.beans.Order;
import com.zepto.beans.PaymentType;
import com.zepto.beans.User;

@Configuration
public class SpringConfig {

	@Bean
	public Order order() {
		Order order = new Order("ORD-123", "Sony Camera Lens f-15c", PaymentType.PREPAID);
		return order;
	}
	
	@Bean
	public Address address() {
		Address address = new Address("BLR", "India");
		return address;
	}
	
	@Bean
	public User user() {
		User user  = new User("USR-123", "Alpha", "Beta");
		return user;
	}
}
