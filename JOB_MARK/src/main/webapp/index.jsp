<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTrackr – Track Your Applications</title>
<link rel="stylesheet" href="css/menu.css">
<link rel="stylesheet" href="css/index.css">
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
<div class="hero">
    <div class="hero-box">
        <img src="img/logo.png" alt="Track Jobs">

        <div class="hero-text">
            <h1>Job<span>Tracker</span></h1>
            <p>Track Your Applications</p>
			
        </div>
    </div>
</div>
<div class="job-search">
			    <a href="jobPortal.jsp" class="search-btn">Search Jobs</a>
			</div>

</body>
</html>
