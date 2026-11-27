package com.amazon.model;

public class Order {
	private static int nextOrderId = 101; // unique orderId
	
	private String orderId;
	private String customerName;
	private String productName;
	private int quantity;
	private String orderStatus;

	public Order(String customerName, String productName, int quantity) {
		super();
		this.orderId = "ORD-" + nextOrderId++; // whenever a new order will place, a unique orderId will be generated  
		this.customerName = customerName;
		this.productName = productName;
		this.quantity = quantity;
		this.orderStatus = "Placed";
	}

	public void setOrderStatus(String orderStatus) {
		this.orderStatus = orderStatus;
	}

	public String getOrderStatus() {
		return orderStatus;
	}

	public String getCustomerName() {
		return customerName;
	}

	public String getProductName() {
		return productName;
	}

	public int getQuantity() {
		return quantity;
	}

	public String getOrderId() {
		return orderId;
	}

	
	
}
