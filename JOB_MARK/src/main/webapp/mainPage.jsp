<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTracker – Track Your Applications</title>
<!--<link rel="stylesheet" href="css/menu.css">-->
<link rel="stylesheet" href="css/mainPage.css">
</head>

<body>
	<script>
		    setTimeout(function () {
		        var msg = document.getElementById("successMsg");
		        if (msg) {
		            msg.style.transition = "opacity 0.5s ease";
		            msg.style.opacity = "0";
		            setTimeout(() => msg.style.display = "none", 500);
		        }
		    }, 3500); 
		</script>
	<div class="navbar">
	    
	    <div class="nav-left">
	        <a href="index.jsp">
	            <img src="img/logo.png" alt="JobTrackr Logo" class="logo-img">
	        </a>
	    </div>

	    <div class="nav-center">
	        <ul class="menu">
	            <li><a href="index.jsp">Home</a></li>
	            <li><a href="menuOptions/about.jsp">About Us</a></li>
	            <li><a href="menuOptions/contact.jsp">Contact Us</a></li>
	        </ul>
	    </div>
		
	    <div class="nav-right">
	        Welcome, <b>${sessionScope.username}</b>
	    </div>

	</div>
	<%
					    String msg = (String) session.getAttribute("successMsg");
					    if (msg != null) {
					%>
					    <div class="success-msg" id="successMsg">
					        <%= msg %>
					    </div>
					<%
					        session.removeAttribute("successMsg");
					    }
					%>
	<div class="dashboard">
	
	    <h2>Dashboard</h2>
	    <p class="subtitle">Manage your job applications in one place</p>

	    <div class="card-container">
		
			<a href="/myApplications" class="card">
				<div class="icon">📋</div>
							        <h3>My Applications</h3>
							        <p>View all applied jobs</p>
						</a>

			<a href="dashborad/insert.jsp" class="card">
			           <div class="icon">➕</div>
			           <h3>Add Application</h3>
			           <p>Insert new job</p>
			</a>

	        <a href="dashborad/update.jsp" class="card">
	            <div class="icon">🔄</div>
	            <h3>Update Status</h3>
	            <p>Change application status</p>
	        </a>

	        <a href="/delete" class="card">
	            <div class="icon">🗑</div>
	            <h3>Delete Application</h3>
	            <p>Remove unwanted entries</p>
	        </a>
			
	        <a href="dashborad/insight.jsp" class="card highlight">
	            <div class="icon">📊</div>
	            <h3>Application Insights</h3>
	            <p>Status-wise job analytics</p>
	        </a>

	        <a href="dashborad/save.jsp" class="card highlight">
	            <div class="icon">⭐</div>
	            <h3>Saved Jobs</h3>
	            <p>Jobs you want to apply later</p>
	        </a>
			
			<a href="jobPortal.jsp" class="card highlight">
				<div class="icon">🔍</div>
			            <h3>SEARCH JOBS</h3>
			            <p>Jobs you want to apply</p>
			</a>
	    </div>
	</div>


</body>
</html>
