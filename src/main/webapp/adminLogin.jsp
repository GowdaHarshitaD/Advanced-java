<!DOCTYPE html>
<html>
<head>
<title>Admin Login</title>

<style>

body{
    font-family: Arial;
    background:#f2f2f2;
}

.container{
    width:350px;
    margin:100px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
}

input{
    width:100%;
    padding:10px;
    margin-top:10px;
}

button{
    width:100%;
    padding:10px;
    background:blue;
    color:white;
    border:none;
    margin-top:15px;
}

</style>

</head>
<link rel="stylesheet" href="style.css">
<body>

<div class="container">

<h2>Admin Login</h2>

<form action="AdminLoginServlet" method="post">

<input type="text" name="username" placeholder="Enter Username">

<input type="password" name="password" placeholder="Enter Password">

<button type="submit">Login</button>

</form>

</div>

</body>
</html>