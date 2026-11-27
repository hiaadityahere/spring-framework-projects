package com.zepto;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.zepto.beans.User;
import com.zepto.config.SpringConfig;

public class App 
{
    public static void main( String[] args )
    {
    	AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
    	User user = context.getBean(User.class);
    	
    	user.displayUserDetails();
    	
    	context.close();
    }
}
