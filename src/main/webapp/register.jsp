<!DOCTYPE html>
<html>
<head>
<title>Register</title>
<link rel="stylesheet" href="style.css">
</head>
<link rel="stylesheet" href="style.css">
<body>

<div class="container">

<h2>Student Registration</h2>

<form action="RegisterServlet" method="post">

<input type="text" name="name" placeholder="Enter Name" required>

<input type="text" name="room" placeholder="Enter Room Number" required>

<input type="email" name="email" placeholder="Enter Email" required>

<input type="password" name="password" placeholder="Enter Password" required>

<button type="submit">Register</button>

</form>

</div>

</body>
</html>