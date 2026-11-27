package com.zepto.beans;

public class Order {

	private String orderId;
	private String productName;
	private PaymentType paymentType;

	public Order(String orderId, String productName, PaymentType paymentType) {
		super();
		this.orderId = orderId;
		this.productName = productName;
		this.paymentType = paymentType;
	}

	public void displayOrderDetails() {
		System.out.println("Order ID: " + orderId);
		System.out.println("Product Name: " + productName);
		System.out.println("Payment Type: " + paymentType);
	}
}
