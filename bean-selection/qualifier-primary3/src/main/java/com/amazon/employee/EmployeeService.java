package com.amazon.employee;

import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Component;

import com.amazon.payment.SalaryPayment;

@Component
public class EmployeeService {

	private SalaryPayment salaryPayment;

	public EmployeeService(@Qualifier("upiTransfer") SalaryPayment salaryPayment) {
		super();
		this.salaryPayment = salaryPayment;
	}
	
	public void paySalary() {
		salaryPayment.processSalary();
	}
	
}
