<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Jobs | JobTrackr</title>
<link rel="stylesheet" href="css/menu.css">
<link rel="stylesheet" href="css/jobportal.css">
</head>
<body>
	<div class="navbar">
	    <div class="logo">
	       
	       <a href="index.jsp"> <img src="img/logo.png" alt="JobTrackr Logo"></a>
	    </div>
		<ul class="menu">
		       <li><a href="index.jsp">Home</a></li>
		       <li><a href="menuOptions/about.jsp">About Us</a></li>
		       <li><a href="menuOptions/contact.jsp">Contact Us</a></li>
		   </ul>
	    <div class="nav-buttons">
	        <form action="/login" method="get">
	            <input type="submit" value="LOG IN" class="btn login-btn">
	        </form>

	        <form action="/create" method="get">
	            <input type="submit" value="CREATE ACCOUNT" class="btn create-btn">
	        </form>
	    </div>
	</div>
	
	<div class="portal-section">
	    <h2>Search Jobs On Popular Portals</h2>

	    <div class="portal-grid">

	        <a href="https://www.naukri.com" target="_blank" class="portal-card">
	            <img src="companyLogo/naukri.png" alt="Naukri">
	        </a>

	        <a href="https://www.indeed.com" target="_blank" class="portal-card">
	            <img src="companyLogo/indeed.png" alt="LinkedIn Jobs">
	        </a>

	        <a href="https://internshala.com" target="_blank" class="portal-card">
	            <img src="companyLogo/internshala.png" alt="Indeed">
	        </a>

	        <a href="https://apna.co" target="_blank" class="portal-card">
	            <img src="companyLogo/apna.png" alt="Glassdoor">
	        </a>
			<a href="https://www.glassdoor.co.in" target="_blank" class="portal-card">
			    <img src="companyLogo/glassdoor.png" alt="Glassdoor">
			</a>
			<a href="https://www.freshersworld.com" target="_blank" class="portal-card">
				<img src="companyLogo/freshersworld.png" alt="Glassdoor">
			</a>
			<a href="https://www.linkedin.com/jobs" target="_blank" class="portal-card">
				<img src="companyLogo/linkedin.png" alt="Glassdoor">
			 </a>
			 <a href="https://www.timesjobs.com" target="_blank" class="portal-card">
			 	<img src="companyLogo/timesjobs.png" alt="Glassdoor">
			 </a>
			 <a href="https://www.shine.com" target="_blank" class="portal-card">
			 	<img src="companyLogo/shine.png" alt="Glassdoor">
			 </a>
			 <a href="https://www.workerlly.com" target="_blank" class="portal-card">
			 	<img src="companyLogo/workerlly.png" alt="Glassdoor">
			 </a>

	    </div>
	</div>
	
</body>
</html>
