package com.pnb;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.pnb.beans.Customer;
import com.pnb.config.SpringConfig;

public class App 
{
    public static void main( String[] args )
    {
    	AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
    	
    	Customer customer = context.getBean(Customer.class);
    	customer.displayCustomerDetails();
    	
    }
}
