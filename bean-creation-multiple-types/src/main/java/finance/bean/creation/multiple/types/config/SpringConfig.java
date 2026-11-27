package finance.bean.creation.multiple.types.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;

import finance.bean.creation.multiple.types.bean.Employee;

@Configuration
@ComponentScan(basePackages = "finance.bean.creation.multiple.types")
public class SpringConfig {

	@Bean("EMP1")
	public Employee employee1() {
		Employee emp = new Employee("Alpha", "Beta");
		return emp;
	}
	
	@Bean("EMP2")
	@Primary
	public Employee employee2() {
		Employee emp = new Employee("Charlie", "Delta");
		return emp;
	}
	
}
