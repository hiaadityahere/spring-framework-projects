package com.amazon.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class OrderStatusController {

	@GetMapping("order-status")
	@ResponseBody
	public String orderStatus(@RequestParam("orderId") String orderId) {
		String currentStatus;
		if (orderId.startsWith("ORD-1")) {
			currentStatus = "Order Placed";
		} else {
			currentStatus = "Order is Preparing and will place by today's evening";
		}
		System.out.println(currentStatus);
		return currentStatus;
	}
}
