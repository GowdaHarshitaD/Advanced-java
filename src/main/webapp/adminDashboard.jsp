<%@ page import="java.sql.*" %>
<%@ page import="com.hostel.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Admin Dashboard</title>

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
    background:blue;
    color:white;
    border:none;
}

</style>

</head>

<body>

<div class="container">

<h2>Admin Dashboard</h2>
<div class="card">
Total Complaints
</div>

<div class="card">
Pending Complaints
</div>

<div class="card">
Resolved Complaints
</div>
<h3>View Complaints</h3>

<table>

<tr>
<th>Complaint ID</th>
<th>Student ID</th>
<th>Complaint Type</th>
<th>Description</th>
<th>Status</th>
<th>Update Status</th>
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

<td>

<form action="UpdateStatusServlet" method="post">

<input type="hidden" name="id"
value="<%= rs.getInt("complaint_id") %>">

<select name="status">

<option>Pending</option>
<option>In Progress</option>
<option>Resolved</option>

</select>

<button type="submit">Update</button>

</form>

</td>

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