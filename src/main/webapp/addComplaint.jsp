<form action="ComplaintServlet" method="post">

Student ID:
<input type="text" name="student_id">

<br><br>

Complaint Type:
<select name="complaint_type">
    <option>Electrical</option>
    <option>Water</option>
    <option>Internet</option>
    <option>Cleaning</option>
</select>

<br><br>

Description:
<textarea name="description"></textarea>

<br><br>

<button type="submit">Submit Complaint</button>

</form>