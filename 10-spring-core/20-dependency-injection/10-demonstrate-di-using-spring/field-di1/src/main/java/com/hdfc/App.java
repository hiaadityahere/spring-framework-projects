package com.hdfc;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.hdfc.bean.Customer;
import com.hdfc.config.SpringConfig;

public class App 
{
    public static void main( String[] args )
    {
        AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
        Customer customer = context.getBean(Customer.class);
        customer.displayCustomerDetails();
        
        context.close();
    }
}
