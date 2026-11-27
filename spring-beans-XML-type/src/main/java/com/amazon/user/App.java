package com.amazon.user;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import com.amazon.user.beans.User;

public class App 
{
    public static void main( String[] args )
    {
    	String configFile = "beans.xml";
    	
    	// 1. create IOC Container
    	ApplicationContext context = new ClassPathXmlApplicationContext(configFile);
    	
    	// 2. Request for Bean
    	User user = context.getBean("user", User.class);
    	
    	user.setUserName("Alpha");
    	user.setType("local");
    	user.setLocation("BLR");
    	
    	// 3. Use the bean
    	user.displayUserInfo();
    }
}
