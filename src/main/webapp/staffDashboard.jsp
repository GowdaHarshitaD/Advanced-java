<%@ page import="java.sql.*" %>
<%@ page import="com.hostel.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Maintenance Staff Dashboard</title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

.container{
    width:80%;
    margin:auto;
    margin-top:40px;
    background:white;
    padding:20px;
    border-radius:10px;
}

table{
    width:100%;
    border-collapse:collapse;
}

table,th,td{
    border:1px solid black;
}

th,td{
    padding:10px;
    text-align:center;
}

button{
    padding:5px 10px;
    background:green;
    color:white;
    border:none;
}

</style>

</head>

<body>

<div class="container">

<h2>Maintenance Staff Dashboard</h2>

<h3>Assigned Complaints</h3>

<table>

<tr>

<th>Complaint ID</th>
<th>Student ID</th>
<th>Complaint Type</th>
<th>Description</th>
<th>Status</th>

</tr>

<%

try{

Connection con = DBConnection.getConnection();

String query = "SELECT * FROM complaints";

PreparedStatement ps = con.prepareStatement(query);

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("complaint_id") %></td>

<td><%= rs.getInt("student_id") %></td>

<td><%= rs.getString("complaint_type") %></td>

<td><%= rs.getString("description") %></td>

<td><%= rs.getString("status") %></td>

</tr>

<%
}

}catch(Exception e){

out.println(e);

}

%>

</table>

</div>

</body>
</html>