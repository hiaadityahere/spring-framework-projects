package com.amazon;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.amazon.config.SpringConfig;
import com.amazon.employee.EmployeeMgmt;

public class App 
{
    public static void main( String[] args )
    {
        ApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
        EmployeeMgmt employeeMgmt =  context.getBean(EmployeeMgmt.class);
        employeeMgmt.displayDetails();
    }
}
