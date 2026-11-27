package finance.bean.creation.multiple.types;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import finance.bean.creation.multiple.types.component.EmployeeMgmt;
import finance.bean.creation.multiple.types.config.SpringConfig;

public class App 
{
    public static void main( String[] args )
    {
        ApplicationContext context = new AnnotationConfigApplicationContext(SpringConfig.class);
        
        EmployeeMgmt employeeMgmt = context.getBean(EmployeeMgmt.class);
        employeeMgmt.displayDetails();
        
    }
}
