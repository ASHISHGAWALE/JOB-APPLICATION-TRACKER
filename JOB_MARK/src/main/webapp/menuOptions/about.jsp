<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTrackr – Track Your Applications</title>
<link rel="stylesheet" href="about.css">
<link rel="stylesheet" href="menu.css">
</head>

<body>
	<div class="navbar">
	    <div class="logo">
	       
	       <a href="../index.jsp"> <img src="logo.png" alt="JobTrackr Logo"></a>
	    </div>
		<ul class="menu">
			       <li><a href="../index.jsp">Home</a></li>
			       <li><a href="about.jsp">About Us</a></li>
			       <li><a href="contact.jsp">Contact Us</a></li>
			   </ul>
	    <div class="nav-buttons">
	        <form action="/login" method="get">
	            <input type="submit" value="LOG IN" class="btn login-btn">
	        </form>
	    </div>
		
	</div>
<div class="about-container">

    <div class="about-image">
        <img src="img2.png" alt="About JobTrackr">
    </div>

    <div class="about-content">
        <h1>About JobTracker</h1>

        <p>
            <strong>JobTracker</strong> is a smart and simple job application tracking platform
            designed to help job seekers manage their applications efficiently.
        </p>

        <p>
            Applying to multiple companies can be confusing. JobTracker helps you
            keep track of where you applied, the role, application date, and current
            status such as <b>Applied, Interview, Selected, or Rejected</b>.
        </p>

        <h3>🎯 Our Mission</h3>
        <p>
            Our mission is to simplify the job search journey by organizing all
            job-related information in one secure place.
        </p>

        <h3>What We Offer</h3>
        <ul>
            <li>Track job applications easily</li>
            <li>Update application status anytime</li>
            <li>Search jobs from popular job portals</li>
            <li>Simple and user-friendly interface</li>
            <li>Secure login and account management</li>
        </ul>

        <h3>Who Can Use JobTrackr?</h3>
        <p>
            Freshers, experienced professionals, and anyone actively applying for jobs
            can benefit from JobTrackr.
        </p>
    </div>

</div>

<footer>
    <p>© 2026 JobTracker | Track Your Applications Smartly</p>
</footer>

</body>
</html>
