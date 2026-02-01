package com.example.demo.controller;

import java.sql.Date;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.dao.CompanyDetails;
import com.example.demo.dao.createUser;
import com.example.demo.entity.CreateUser;
import com.example.demo.entity.companyDetails;

import jakarta.servlet.http.HttpSession;


@Controller
public class FileController {
	@Autowired
	private createUser repo;
	
	@Autowired
	private CompanyDetails repoCD;
	
	@RequestMapping("/show")		//starting page 
		public String home() {
			return "index";
		}
	
	@GetMapping("/login")			//login vr click kela ka login page vr jato
	public String login() {
		return "login";
	}
	
	@GetMapping("/create")			// create acc vr click kela ki create page vr jato
	public String create() {
		return "create";
	}
	
	//log in page vr sumbit kela ki credential database madhun chech karto aani main page vr return karto
	//----------------------------------------------------------------------------------------------------
	@PostMapping("/submitlogin")
	   public String login(@RequestParam("email") String email,@RequestParam("pass") String pass,
			   Model model, HttpSession session) {
	        CreateUser user = repo.findByMailAndPass(email, pass);
	        if (user != null) {
	        	session.setAttribute("username", user.getName());
	            return "mainPage";
	        } else {
	            model.addAttribute("error", "Invalid email or password");
	            return "login"; 
	        }
	    }
	 //-----------------------------------------------------------------------------------------------------------------
	// create account vrcha data database madhe submit karto
	
	 @PostMapping("/createUser")
	    public String createUser(@RequestParam("ename") String name,@RequestParam("date") Date date,
	    		@RequestParam("email") String mail, @RequestParam("pass") String pass) {

	        CreateUser user = new CreateUser();
	        user.setName(name);
	        user.setDate(date);
	        user.setMail(mail);
	        user.setPass(pass);

	        repo.save(user); 

	        return "login"; 
	    }
	 //--------------------------------------------------------------------------------------------------
	 
	 @PostMapping("/insertdata")
	 public String insert(@RequestParam("name") String name,@RequestParam("role") String role, 
			 @RequestParam("package") int salary,@RequestParam("location") String location,
			 @RequestParam("date") Date appliedDate,@RequestParam("status") String status,
			 HttpSession session
			 ) {
		 System.out.println("INSERT CONTROLLER HIT");
		 companyDetails cd = new companyDetails();
		 cd.setCompanyName(name);
		 cd.setJobRole(role);
		 cd.setSalary(salary);
		 cd.setLocation(location);
		 cd.setAppliedDate(appliedDate);
		 cd.setStatus(status);
		 repoCD.save(cd);
		 session.setAttribute(
			        "successMsg", "✅ Job application inserted successfully!"
			    );
		 
		 return "mainPage";
	 }
	 
	 //-----------------------------------------------------------------------------------------------
	 @GetMapping("/myApplications")
	    public String myApplications(Model model) {

	        List<companyDetails> list = repoCD.findAll();
	        System.out.println("APPLICATION COUNT = " + list.size());

	        model.addAttribute("applications", list);
	        return "dashborad/appliedjobs";
	    }
	 
	 //---------------------------------------------------------------------------------------------------
	 @GetMapping("/delete")
	    public String myApplicationsdelete(Model model) {

	        List<companyDetails> list = repoCD.findAll();
	        System.out.println("APPLICATION COUNT = " + list.size());

	        model.addAttribute("applications", list);
	        return "dashborad/delete";
	    }
	 @GetMapping("/deletedata")
	 public String deletedata(@RequestParam("eid") int id) {
		 repoCD.deleteById(id);
		 return "dashborad/delete";
	 }
	 //------------------------------------------------------------------------------------------------------
	 @PostMapping("/updateStatus")
	 public String updateStatus(
	         @RequestParam("id") int id,
	         @RequestParam("status") String status, 
	         HttpSession session,Model model
	 ) {
	     Optional<companyDetails> optional = repoCD.findById(id);

	     if (optional.isPresent()) {
	         companyDetails cd = optional.get();
	         cd.setStatus(status);
	         repoCD.save(cd);

	         session.setAttribute(
	             "updateMsg", "✅ Status updated successfully!"
	         );
	     } else {
	         session.setAttribute(
	             "updateMsg", "❌ Record not found!"
	         );
	     }
	     System.out.println("updated");
	     return "dashborad/update";
	 }
	 
}
