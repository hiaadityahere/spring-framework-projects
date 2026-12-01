/**
 * As far i have not covered service layer, that's why i am writing
 * all the business logic here. 
 */

package com.rapido.controller;

import java.util.Random;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.rapido.request.BookingRequest;

@Controller
public class BookingController {
	
	@GetMapping("showBookingPage")
	public String showBookPage() {
		return "booking-page";
	}
	
	@PostMapping("bookRide")
	public String acceptBooking(@ModelAttribute BookingRequest bookingRequest, Model model) {
		
		System.out.println("Mobile: " + bookingRequest.getMobile());
		System.out.println("Source: " + bookingRequest.getSource());
		System.out.println("Destination: " + bookingRequest.getDestination());
		System.out.println("Ride Type: " + bookingRequest.getRideType());
		System.out.println("Amount: " + bookingRequest.getAmount());
		
		Random random = new Random();
		
		// random number of 2 digit for ETA
		int eta = random.nextInt(90) + 10;
		
		// random number of 6 digit for OTP
		int otp = random.nextInt(9_00_000) + 1_00_000;
		
		// set the response, which user accept after booking ride
		model.addAttribute("riderName", "Alpha");
		model.addAttribute("carNo", "KA05 MX1234");
		model.addAttribute("eta", eta);
		model.addAttribute("otp", otp);
		
		return "booking-confirmation";
	}
	
}
