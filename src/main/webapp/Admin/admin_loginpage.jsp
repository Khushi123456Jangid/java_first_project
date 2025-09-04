<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<header>
	<h1>Welcome To Admin Page</h1>
	<img src="" alt="Admin Logo"/>
</header>
<nav>
	<ul>
		<li><a href="about.jsp">About</a></li>
		<li><a href="contact.jsp">Contact</a></li>
		<li><a href="services.jsp">Services</a></li>
	</ul>
</nav>
<section>
	<form action="AdminLoginServlet" method="post">
		<lable for="aname">Admin Name:</lable>
		<input type="text" name="aname" required/>
		<lable for="aemail">Admin Email:</lable>
		<input type="email" name="aemail" required/>
		<lable for="apassword">Admin Password:</lable>
		<input type="password" name="apassword" required/>
	</form>
</section>
</body>
</html>