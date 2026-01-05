package com.tka.controller;
import com.tka.service.EmployeeService;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.tka.model.Employee;
import com.tka.repository.EmployeeRepository;

@Controller
@RequestMapping("/employees")
public class EmployeeController {

    private final EmployeeService employeeService;
	
	@Autowired
	EmployeeRepository repository;

    EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }
	
	@GetMapping
    public String list(Model model) {
        model.addAttribute("employees", repository.findAll());
        List<Employee> list = repository.findAll();
        System.out.println("List Size is -> "+list.size());
        return "employee-list";
    }

	@GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("employee", new Employee());
        return "employee-form";
    }

    @PostMapping("/save")
    public String save(Employee emp) {
    	repository.save(emp);
        return "redirect:/employees";
    }

}
