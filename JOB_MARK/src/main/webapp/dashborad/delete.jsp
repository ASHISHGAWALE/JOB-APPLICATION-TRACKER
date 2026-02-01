<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
	<%@ page import="java.util.List" %>
	<%@ page import="com.example.demo.entity.companyDetails" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTrackr – Track Your Applications</title>
<link rel="stylesheet" href="../css/menu.css">
<link rel="stylesheet" href="../dashborad/css/delete.css">
<link rel="stylesheet" href="../dashborad/css/myapplication.css">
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
	
	<form action="deletedata" class="delete-form">
	    <label>Enter ID</label>
	    <input type="number" name="eid" placeholder="Enter ID" required>
	    <input type="submit" value="Delete">
	</form>
	
	<h2>My Job Applications</h2>

	<h3>
	    Total Records: ${applications.size()}
	</h3>

	<table >
	    <tr>
	        <th>ID</th>
	        <th>Company</th>
	        <th>Role</th>
	        <th>Package</th>
	        <th>Location</th>
	        <th>Date</th>
	        <th>Status</th>
	    </tr>

		<%
		    List<companyDetails> applications =
		            (List<companyDetails>) request.getAttribute("applications");

		    if (applications != null && !applications.isEmpty()) {
		        for (companyDetails app : applications) {
		%>
		<tr>
		    <td><%= app.getId() %></td>
		    <td><%= app.getCompanyName() %></td>
		    <td><%= app.getJobRole() %></td>
		    <td><%= app.getSalary() %></td>
		    <td><%= app.getLocation() %></td>
		    <td><%= app.getAppliedDate() %></td>
		    <td><%= app.getStatus() %></td>
		</tr>
		<%
		        }
		    } else {
		%>
		<tr>
		    <td colspan="7">No Applications Found</td>
		</tr>
		<%
		    }
		%>

	</table>


</body>
</html>