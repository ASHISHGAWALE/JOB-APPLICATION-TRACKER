<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us | JobTrackr</title>
<link rel="stylesheet" href="contact.css">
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

<div class="contact-container">

    <div class="contact-image">
        <img src="<%=request.getContextPath()%>/img/img3.png" alt="Contact Us">
    </div>

    <div class="contact-form">
        <h2>Get in Touch</h2>
        <p>Have questions or feedback? We’re here to help you track your career better.</p>

        <form onsubmit="return validateForm()">

            <label>Full Name</label>
            <input type="text" id="name" placeholder="Enter your name">

            <label>Email Address</label>
            <input type="email" id="email" placeholder="Enter your email">

            <label>Message</label>
            <textarea id="message" rows="5" placeholder="Write your message here"></textarea>

            <button type="submit">Send Message</button>
        </form>

        <p id="successMsg"></p>
    </div>

</div>


<script>
function validateForm() {
    let name = document.getElementById("name").value.trim();
    let email = document.getElementById("email").value.trim();
    let message = document.getElementById("message").value.trim();
    let msg = document.getElementById("successMsg");

    if(name === "" || email === "" || message === "") {
        alert("All fields are required!");
        return false;
    }

    msg.innerHTML = "✅ Thank you! We will contact you soon.";
    msg.style.color = "green";

    return false; 
}
</script>

</body>
</html>
