package com.irctc.payment;

import org.springframework.stereotype.Component;

@Component("cardPayment")
public class CardPayment implements Payment {

	@Override
	public void pay(double amount) {
		System.out.println("Payment of INR " + amount + " using Debit/Credit Card");
	}

}
