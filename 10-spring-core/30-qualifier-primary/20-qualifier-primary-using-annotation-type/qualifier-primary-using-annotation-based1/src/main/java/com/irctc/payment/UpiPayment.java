package com.irctc.payment;

import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

@Component("upiPayment")
@Primary
public class UpiPayment implements Payment {
	
	@Override
	public void pay(double amount) {
		System.out.println("Payment of INR " + amount + " using UPI");
	}
}
