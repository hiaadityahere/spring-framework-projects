package com.amazon.payment;

public class SalaryPayment {

	private String paymentMode;
	private String paymentReference;

	public SalaryPayment(String paymentMode, String paymentReference) {
		super();
		this.paymentMode = paymentMode;
		this.paymentReference = paymentReference;
	}

	public void processSalary() {
		System.out.println("Payment Details: "
			+ "\n===================================="
			+ "\n\tPayment Mode: " + paymentMode
			+ "\n\tPayment Reference: " + paymentReference
			+ "\n===================================="
			+ "\nSalary processed successfully."
		);
	}
	
}
