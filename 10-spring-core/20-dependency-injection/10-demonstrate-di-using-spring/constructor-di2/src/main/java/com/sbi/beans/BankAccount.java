package com.sbi.beans;

public class BankAccount {

	private String accountNo;
	private AccountType accountType; // enum

	public BankAccount(String accountNo, AccountType accountType) {
		super();
		this.accountNo = accountNo;
		this.accountType = accountType;
	}
	
	public void displayBankDetails() {
		System.out.println("Account No: " + accountNo);
		System.out.println("Account Type: " + accountType);
	}
}
