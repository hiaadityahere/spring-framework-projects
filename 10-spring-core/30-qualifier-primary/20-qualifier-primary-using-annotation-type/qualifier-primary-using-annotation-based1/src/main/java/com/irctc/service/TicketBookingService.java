package com.irctc.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Component;

import com.irctc.payment.Payment;

@Component
public class TicketBookingService {

	/*
	// field injection
	@Autowired
	@Qualifier("cardPayment")
	private Payment payment;
	*/
	
	
	// constructor injection
	private final Payment payment;
	@Autowired
	public TicketBookingService(@Qualifier("netBankingPayment") Payment payment) {
		this.payment = payment;
	}
	
	public void bookTicket() {
		double ticketAmount = 1850.00;
		System.out.println("Booking IRCTC train ticket...");
		payment.pay(ticketAmount);
		System.out.println("Ticket booked successfully!");
	}
}
