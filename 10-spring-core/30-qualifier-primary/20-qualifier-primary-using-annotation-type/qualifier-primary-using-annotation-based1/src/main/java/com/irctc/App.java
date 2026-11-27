package com.irctc;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.irctc.config.SpringConfig;
import com.irctc.service.TicketBookingService;

public class App 
{
    public static void main( String[] args )
    {
    	// creating IoC container
    	AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
    	
    	// retrieving TicketBookingService bean
    	TicketBookingService bookingService = context.getBean(TicketBookingService.class);
    	
    	// booking train ticket
    	bookingService.bookTicket();
    	
    	// close the container
    	context.close();
    }
}
