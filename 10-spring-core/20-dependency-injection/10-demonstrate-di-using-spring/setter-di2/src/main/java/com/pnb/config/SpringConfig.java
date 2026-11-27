package com.pnb.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.pnb.beans.AccountType;
import com.pnb.beans.BankAccount;
import com.pnb.beans.Customer;

@Configuration
public class SpringConfig {

	@Bean
	public BankAccount bankAccount() {
		BankAccount bankAccount = new BankAccount("123546789", AccountType.SALARY);
		return bankAccount;
	}
	
	@Bean
	public Customer customer() {
		Customer customer = new Customer("Alpha", "Beta");
		customer.setBankAccount(bankAccount());
		return customer;
	}
}
