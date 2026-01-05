package com.tka.emp_mgnt_system;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan("com.tka")
@EntityScan("com.tka.model")
@EnableJpaRepositories("com.tka.repository")
public class EmpMgntSystemApplication {

	public static void main(String[] args) {
		SpringApplication.run(EmpMgntSystemApplication.class, args);
		System.err.println("############ Employee Managment App ##########");
	}

}
