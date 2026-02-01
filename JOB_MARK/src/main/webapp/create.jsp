<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTrackr – Track Your Applications</title>
<link rel="stylesheet" href="css/menu.css">
<link rel="stylesheet" href="css/create.css">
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
    </div>
	
</div>
<div class="form">
    <h2>Create Account</h2>
    <form action="createUser" method="post">

        <label>Name</label>
        <input type="text" name="ename" placeholder="Enter your full name" required>

        <label>Date of Birth</label>
        <input type="date" name="date" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="pass" placeholder="Enter password" required>

        <input type="submit" value="CREATE ACCOUNT">
    </form>
</div>


</body>
</html>
