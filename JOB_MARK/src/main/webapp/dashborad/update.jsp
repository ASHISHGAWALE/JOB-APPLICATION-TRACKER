<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
	<%@ page import="java.util.List" %>
	<%@ page import="com.example.demo.entity.companyDetails" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTrackr – Track Your Applications</title>
<link rel="stylesheet" href="css/update.css">
<link rel="stylesheet" href="../dashborad/css/update.css">

</head>

<body>
	<div class="navbar">
	    <div class="logo">
	       
	       <a href="../mainPage.jsp"> <img src="../img/logo.png" alt="JobTrackr Logo"></a>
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

	    <h2>Update Application Status</h2>

	    <%
	        String msg = (String) session.getAttribute("updateMsg");
	        if (msg != null) {
	    %>
	        <div class="success-msg" id="successMsg">
	            <%= msg %>
	        </div>
	    <%
	            session.removeAttribute("updateMsg");
	        }
	    %>

	    <form action="/updateStatus" method="post">

	        <div class="form-group">
	            <label>Application ID</label>
	            <input type="number" name="id" placeholder="Enter application ID" required>
	        </div>

	        <div class="form-group">
	            <label>New Status</label>
	            <select name="status" required>
	                <option value="">Select Status</option>
	                <option value="Applied">Applied</option>
	                <option value="Interview">Interview</option>
	                <option value="Rejected">Rejected</option>
	                <option value="Selected">Selected</option>
	            </select>
	        </div>

	        <input type="submit" value="Update Status" class="submit-btn">

	    </form>
	</div>

	<script>
	    setTimeout(() => {
	        const msg = document.getElementById("successMsg");
	        if (msg) {
	            msg.style.opacity = "0";
	            setTimeout(() => msg.style.display = "none", 500);
	        }
	    }, 3500);
	</script>


</body>
</html>