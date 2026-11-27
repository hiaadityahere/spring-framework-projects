package com.hdfc.bean;

public class BankAccount {

	private String accountId;
	private AccountType accountType;

	public BankAccount(String accountId, AccountType accountType) {
		super();
		this.accountId = accountId;
		this.accountType = accountType;
	}

	public void displayAccountDetails() {
		System.out.println("Account ID: " + accountId);
		System.out.println("Account Type: " + accountType);
	}
}
