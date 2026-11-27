package com.sbi.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.sbi.beans.AccountType;
import com.sbi.beans.BankAccount;
import com.sbi.beans.Customer;

@Configuration
public class SpringConfig {

	@Bean
	public BankAccount bankAccount() {
		BankAccount bankAccount = new BankAccount("123456", AccountType.SALARY);
		return bankAccount;
	}
	
	@Bean
	public Customer customer() {
		Customer customer = new Customer("Alpha", "Beta", bankAccount());
		return customer;
	}
	
}
