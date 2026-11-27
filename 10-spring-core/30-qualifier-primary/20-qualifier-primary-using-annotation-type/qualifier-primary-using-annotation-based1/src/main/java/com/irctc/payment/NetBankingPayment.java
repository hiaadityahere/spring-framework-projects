package com.irctc.payment;

import org.springframework.stereotype.Component;

@Component("netBankingPayment")
public class NetBankingPayment implements Payment {

	@Override
	public void pay(double amount) {
		System.out.println("Payment of INR " + amount + " using Net Banking");

	}

}
