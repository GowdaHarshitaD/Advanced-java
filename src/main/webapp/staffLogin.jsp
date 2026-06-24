<!DOCTYPE html>
<html>
<head>
<title>Maintenance Staff Login</title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

.container{
    width:350px;
    margin:100px auto;
    background:white;
    padding:30px;
    border-radius:10px;
}

input{
    width:100%;
    padding:10px;
    margin-top:10px;
}

button{
    width:100%;
    padding:10px;
    background:green;
    color:white;
    border:none;
    margin-top:15px;
}

</style>

</head>
<link rel="stylesheet" href="style.css">
<body>

<div class="container">

<h2>Maintenance Staff Login</h2>

<form action="StaffLoginServlet" method="post">

<input type="text" name="staff_name"
placeholder="Enter Staff Name">

<input type="password" name="phone"
placeholder="Enter Password">

<button type="submit">Login</button>

</form>

</div>

</body>
</html>