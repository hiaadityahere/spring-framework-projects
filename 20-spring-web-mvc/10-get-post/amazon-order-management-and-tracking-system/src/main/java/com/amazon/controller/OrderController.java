package com.amazon.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.amazon.model.Order;

@Controller
public class OrderController {

	private final Map<String, Order> orders = new HashMap<>();

	// place an order
	@PostMapping("order/place")
	@ResponseBody
	public String placeOrder(@RequestParam("customerName") String customerName,
			@RequestParam("productName") String productName, @RequestParam("quantity") int quantity) {

		Order order = new Order(customerName, productName, quantity);
		orders.put(order.getOrderId(), order);

		// Display order information in Eclipse Console
        System.out.println("========== ORDER PLACED ==========");
        System.out.println("Order ID      : " + order.getOrderId());
        System.out.println("Customer Name : " + order.getCustomerName());
        System.out.println("Product Name  : " + order.getProductName());
        System.out.println("Quantity      : " + order.getQuantity());
        System.out.println("Order Status      : " + order.getOrderStatus());
        System.out.println("==================================");
		
		return "Order Placed Successfully with Order ID: " + order.getOrderId();
	}

	// track order
	@GetMapping("order/track")
	@ResponseBody
	public String trackOrder(@RequestParam("orderId") String orderId) {
		Order order = orders.get(orderId);

		if (order == null) {
	        return "Order not found!";
	    }
		
		System.out.println("========== YOUR ORDER ==========");
        System.out.println("Order ID      : " + order.getOrderId());
        System.out.println("Customer Name : " + order.getCustomerName());
        System.out.println("Product Name  : " + order.getProductName());
        System.out.println("Quantity      : " + order.getQuantity());
        System.out.println("Order Status      : " + order.getOrderStatus());
        System.out.println("==================================");

        String currentOrder = "Order ID: " + order.getOrderId() + "\nCustomer Name: " + order.getCustomerName() + "\nProduct Name: " + order.getProductName() + "\nQuantity: " + order.getQuantity() + "\nOrder Status: " + order.getOrderStatus();
        
		return currentOrder;
	}
	
	// view all order
	@GetMapping("orders/all")
	@ResponseBody
	public String viewAllOrder() {
		
		String orderDetails = "";
		
		if (orders.isEmpty()) {
	        return "No orders available!";
	    }
		
		for (Map.Entry<String, Order> entry : orders.entrySet()) {
			String orderId = entry.getKey();
			Order order = entry.getValue();
			
			System.out.println("Order ID: " + orderId);
		    System.out.println("Customer Name: " + order.getCustomerName());
		    System.out.println("Product Name: " + order.getProductName());
		    System.out.println("Quantity: " + order.getQuantity());
		    System.out.println("Order Status      : " + order.getOrderStatus());
		    
		    orderDetails  = orderDetails + "Order ID: " + orderId
			        + ", Customer Name: " + order.getCustomerName()
			        + ", Product Name: " + order.getProductName()
			        + ", Quantity: " + order.getQuantity() 
		    		+ ", Order Status : " + order.getOrderStatus();
		}
		
		return orderDetails;
	}
	
	// cancel order
	@PostMapping("order/cancel")
	@ResponseBody
	public String cancelOrder(@RequestParam("orderId") String orderId) {
		Order order = orders.get(orderId);
		
		if (order == null) {
	        return "Order not found!";
	    }

	    if (order.getOrderStatus().equals("Cancelled")) {
	        return "Order is already cancelled!";
	    }
		
		order.setOrderStatus("Cancelled");
		
		return "Order cancelled Successfully";
	}
	
}
