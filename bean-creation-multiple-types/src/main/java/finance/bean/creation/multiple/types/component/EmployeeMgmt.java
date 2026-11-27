package finance.bean.creation.multiple.types.component;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Component;

import finance.bean.creation.multiple.types.bean.Employee;

@Component
public class EmployeeMgmt {
	
	@Autowired
	@Qualifier("EMP1")
	Employee employee;
	
	public void displayDetails() {
		System.out.println("EmployeeMgmt.displayDetails() START");
		employee.display();
		System.out.println("EmployeeMgmt.displayDetails() END");
	}
}
