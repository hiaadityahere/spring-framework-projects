package com.flipkart.constructor_DI;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.flipkart.beans.Employee;
import com.flipkart.config.SpringConfig;

public class App 
{
    public static void main( String[] args )
    {
    	ApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
    	
    	Employee employee = context.getBean(Employee.class);
    	
    	System.out.println(employee);
    	
    }
}
