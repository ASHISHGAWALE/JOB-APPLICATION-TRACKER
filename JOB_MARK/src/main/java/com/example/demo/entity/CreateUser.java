package com.example.demo.entity;

import java.sql.Date;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class CreateUser {
	private String name;
	private Date date;
	@Id
	private String mail;
	private String pass;
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public Date getDate() {
		return date;
	}
	public void setDate(Date date) {
		this.date = date;
	}
	public String getMail() {
		return mail;
	}
	public void setMail(String mail) {
		this.mail = mail;
	}
	public String getPass() {
		return pass;
	}
	public void setPass(String pass) {
		this.pass = pass;
	}
	@Override
	public String toString() {
		return "CreateUser [name=" + name + ", date=" + date + ", mail=" + mail + ", pass=" + pass + "]";
	}
	public CreateUser(String name, Date date, String mail, String pass) {
		super();
		this.name = name;
		this.date = date;
		this.mail = mail;
		this.pass = pass;
	}
	public CreateUser() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	
	
	
	
}
