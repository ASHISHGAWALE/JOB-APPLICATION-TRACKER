package com.example.demo.entity;

import java.sql.Date;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class companyDetails {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;
	private String companyName;
	private String jobRole;
	private int Salary;
	private String location;
	private Date appliedDate;
	private String status;
	@Override
	public String toString() {
		return "companyDetails [id=" + id + ", companyName=" + companyName + ", jobRole=" + jobRole + ", Salary="
				+ Salary + ", location=" + location + ", appliedDate=" + appliedDate + ", status=" + status + "]";
	}
	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public String getCompanyName() {
		return companyName;
	}
	public void setCompanyName(String companyName) {
		this.companyName = companyName;
	}
	public String getJobRole() {
		return jobRole;
	}
	public void setJobRole(String jobRole) {
		this.jobRole = jobRole;
	}
	public int getSalary() {
		return Salary;
	}
	public void setSalary(int salary) {
		Salary = salary;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public Date getAppliedDate() {
		return appliedDate;
	}
	public void setAppliedDate(Date appliedDate) {
		this.appliedDate = appliedDate;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public companyDetails(Long id, String companyName, String jobRole, int salary, String location, Date appliedDate,
			String status) {
		super();
		this.id = id;
		this.companyName = companyName;
		this.jobRole = jobRole;
		Salary = salary;
		this.location = location;
		this.appliedDate = appliedDate;
		this.status = status;
	}
	public companyDetails() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	
	
	
	

}
