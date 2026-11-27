package com.amazon.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;

import com.amazon.payment.Payment;

@Configuration
@ComponentScan(basePackages = "com.amazon")
public class SpringConfig {

	@Bean("upi")
	@Primary
	public Payment upi() {
		Payment payment = new Payment("REF-UPI-12345");
		return payment;
	}
	
	@Bean("card")
	public Payment card() {
		Payment payment = new Payment("REF-CARD-654321");
		return payment;
	}
}
