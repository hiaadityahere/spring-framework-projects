package com.hdfc.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.hdfc.bean.AccountType;
import com.hdfc.bean.BankAccount;
import com.hdfc.bean.Customer;

@Configuration
public class SpringConfig {

	@Bean
	public BankAccount bankAccount() {
		BankAccount bankAccount = new BankAccount("123456789", AccountType.SALARY);
		return bankAccount;
	}
	
	@Bean
	public Customer customer() {
		Customer customer = new Customer("Alpha", "Beta");
		return customer;
	}
}
