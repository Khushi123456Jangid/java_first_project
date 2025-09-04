<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Eclat | Let's SignUp</title>
<link rel="stylesheet" type="text/css" href="Style/signup.css"/>
</head>
<body>
	<form method="post" id="selection" onsubmit="handleSubmit(event)">
    <h1 id="tagLine">Eclat | Events organize with love</h1>
    <div id="formDiv">
        <lable>Admin: </lable><input type="radio" name="userType" value="admin" class="radioBtn"/><br/>
        <lable>Organizer: </lable><input type="radio" name="userType" value="organizer" class="radioBtn"/><br/>
        <lable>User: </lable><input type="radio" name="userType" value="user" class="radioBtn"/><br/>
    </div>
    <input type="submit" value="Launch Now!" class="submitBtn"/>
</form>
<script>
function toggleForm() {
    const form = document.getElementById('selection');
    form.style.display = form.style.display === 'none' ? 'flex' : 'none';
}
function handleSubmit(event) {
    event.preventDefault(); 
    const selectedOption = document.querySelector('input[name="userType"]:checked');
    if (!selectedOption) {
        alert('Please select a user type (Admin, Organize, or User).');
        return;
    }
    const userType = selectedOption.value;
    if (userType === 'admin') {
        window.location.href = '<%= request.getContextPath() %>/Admin/admin_loginpage.jsp';
    } else if (userType === 'organizer') {
        window.location.href = '<%= request.getContextPath() %>/Organizer/organizer_loginpage.jsp';
    } else if (userType === 'user') {
        window.location.href = '<%= request.getContextPath() %>/User/user_loginpage.jsp';
    }
}
</script>
</body>
</html>