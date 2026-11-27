package com.amazon.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;

import com.amazon.payment.SalaryPayment;

@Configuration
@ComponentScan(basePackages = "com.amazon")
public class SpringConfig {

	@Bean("bankTransfer")
	@Primary
	public SalaryPayment bankTransfer() {
		SalaryPayment salaryPayment = new SalaryPayment("Bank Transfer", "BANK-EMP-101");
		return salaryPayment;
	}
	
	@Bean("upiTransfer")
	public SalaryPayment upiTransfer() {
		SalaryPayment salaryPayment = new SalaryPayment("UPI Transfer", "UPI-EMP-101");
		return salaryPayment;
	}
}
