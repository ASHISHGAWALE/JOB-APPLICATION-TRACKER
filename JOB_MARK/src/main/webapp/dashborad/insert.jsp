<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTrackr – Track Your Applications</title>
<link rel="stylesheet" href="../css/menu.css">
<link rel="stylesheet" href="../dashborad/css/insert.css">
</head>

<body>
	
	<div class="navbar">
	    <div class="logo">
	       
	       <a href="index.jsp"> <img src="../img/logo.png" alt="JobTrackr Logo"></a>
	    </div>
		<ul class="menu">
			       <li><a href="index.jsp">Home</a></li>
			       <li><a href="menuOptions/about.jsp">About Us</a></li>
			       <li><a href="menuOptions/contact.jsp">Contact Us</a></li>
			   </ul>
		
	</div>
	
	<div class="back-container">
		 <a href="../mainPage.jsp" class="back-btn">← Back</a>
	</div>
	<div class="form-container">
		
		
		<h2>Add Job Application</h2>

	    <form action="/insertdata" method="post">

	        <div class="form-group">
	            <label>Company Name</label>
	            <input type="text" name="name" placeholder="Enter company name" required>
	        </div>

	        <div class="form-group">
	            <label>Job Role</label>
	            <input type="text" name="role" placeholder="Enter job role" required>
	        </div>

	        <div class="form-group">
	            <label>Package (LPA)</label>
	            <input type="number" name="package" placeholder="e.g. 6" required>
	        </div>

	        <div class="form-group">
	            <label>Location</label>
	            <input type="text" name="location" placeholder="e.g. Pune, Bangalore" required>
	        </div>

	        <div class="form-group">
	            <label>Applied Date</label>
	            <input type="date" name="date" required>
	        </div>

	        <div class="form-group">
	            <label>Status</label>
	            <select name="status" required>
	                <option value="">Select Status</option>
	                <option value="Applied">Applied</option>
	                <option value="Interview">Interview</option>
	                <option value="Rejected">Rejected</option>
	                <option value="Selected">Selected</option>
	            </select>
	        </div>

	        <input type="submit" value="Save Application" class="submit-btn">

	    </form>
	</div>


</body>
</html>