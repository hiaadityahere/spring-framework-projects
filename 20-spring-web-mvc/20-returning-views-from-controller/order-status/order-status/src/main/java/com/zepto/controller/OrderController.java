package com.zepto.controller;

import java.time.LocalDateTime;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class OrderController {
	
	@GetMapping("orderStatus")
	public String orderStatus(@RequestParam("orderId") String orderId, @RequestParam("productName") String productName, Model model) {
		
		model.addAttribute("orderId", orderId);
		model.addAttribute("productName", productName);
		model.addAttribute("orderTime", LocalDateTime.now());
		model.addAttribute("orderStatus", "PLACED");
		model.addAttribute("remarks", "Your order is on the way, Please wait for 13 min.");
		
		return "order-status";
	}
}
