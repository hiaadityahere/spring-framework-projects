package com.rapido.request;

public class BookingRequest {
	private String mobile;
	private String source;
	private String destination;
	private String rideType;
	private String amount;
	public String getMobile() {
		return mobile;
	}
	public String getSource() {
		return source;
	}
	public String getDestination() {
		return destination;
	}
	public String getRideType() {
		return rideType;
	}
	public String getAmount() {
		return amount;
	}
	public void setMobile(String mobile) {
		this.mobile = mobile;
	}
	public void setSource(String source) {
		this.source = source;
	}
	public void setDestination(String destination) {
		this.destination = destination;
	}
	public void setRideType(String rideType) {
		this.rideType = rideType;
	}
	public void setAmount(String amount) {
		this.amount = amount;
	}
	
	
}
