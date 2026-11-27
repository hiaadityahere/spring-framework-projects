package com.sbi;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.sbi.beans.Customer;
import com.sbi.config.SpringConfig;

public class App 
{
    public static void main( String[] args )
    {
    	ApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
    	Customer customer = context.getBean(Customer.class);
    	customer.displayCustomerDetails();
    	
    	((AnnotationConfigApplicationContext)context).close();
    }
}
