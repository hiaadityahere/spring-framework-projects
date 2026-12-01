package com.irctc.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.irctc.model.Booking;

@Controller
public class BookingController {
	
	@PostMapping("/bookTicket")
	@ResponseBody
	public String bookTicket(@ModelAttribute Booking booking) {
		
		System.out.println("From Station: " + booking.getFrom());
		System.out.println("To Station: " + booking.getTo());
		System.out.println("Passenger Name: " + booking.getPaxName());
		System.out.println("Date of Journey: " + booking.getDoj());
		System.out.println("Train Name: " + booking.getTrainName());
		
		return "Ticket Booked ";
	}
}
