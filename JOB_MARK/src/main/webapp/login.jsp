<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JobTrackr – Track Your Applications</title>
<link rel="stylesheet" href="css/login.css">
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
    </div>
	<div class="form">
	    <h2>Login</h2>
		<c:if test="${not empty error}">
		        <p style="color:red; text-align:center;">
		            ${error}
		        </p>
		    </c:if>
	    <form action="submitlogin" method="post">

	        <label>Email</label>
	        <input type="email" name="email" placeholder="Enter your email" required>

	        <label>Password</label>
	        <input type="password" name="pass" placeholder="Enter your password" required>

	        <input type="submit" value="Log In">
	    </form>

	    <div class="extra">
	        <p>Don't have an account? <a href="create">Create Account</a></p>
	    </div>
	</div>
</div>


</body>
</html>
