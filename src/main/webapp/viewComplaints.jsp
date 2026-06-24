<%@ page import="java.sql.*,com.hostel.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
<title>View Complaints</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

<h2>Complaint List</h2>

<table border="1" width="100%">
<tr>
<th>ID</th>
<th>Name</th>
<th>Room</th>
<th>Type</th>
<th>Description</th>
<th>Status</th>
</tr>

<%
try {
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("select * from complaints");

while(rs.next()) {
%>

<tr>
<td><%= rs.getInt(1) %></td>
<td><%= rs.getString(2) %></td>
<td><%= rs.getString(3) %></td>
<td><%= rs.getString(4) %></td>
<td><%= rs.getString(5) %></td>
<td><%= rs.getString(6) %></td>
</tr>

<%
}

} catch(Exception e) {
out.println(e);
}
%>

</table>

</div>

</body>
</html>