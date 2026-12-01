package com.foodie.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class OrderController {
	
	@RequestMapping(value = "/orderStatus/{orderId}", method = RequestMethod.GET)
	@ResponseBody
	public String deliveryStatus(@PathVariable("orderId") String orderId) {
		System.out.println("Order ID: " + orderId + " is Processing");
		return "Your Order with Order ID: " + orderId + " is processing";
	}
}
