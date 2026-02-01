package com.example.demo.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.demo.entity.CreateUser;
import com.example.demo.entity.companyDetails;

@Repository
public interface createUser extends JpaRepository<CreateUser, String> {
	CreateUser findByMailAndPass(String mail, String pass);


}
