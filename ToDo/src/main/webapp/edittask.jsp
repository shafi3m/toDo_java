<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*,com.todo.controller.DBConnection" %>
<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM todos WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<html>
<body>
    <h3>Edit Task</h3>
    <form action="editTask" method="post">
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
        Title: <input type="text" name="title" value="<%= rs.getString("title") %>"><br>
        Description: <textarea name="description"><%= rs.getString("description") %></textarea><br>
        Status:
        <select name="status">
            <option <%= rs.getString("status").equals("Pending") ? "selected" : "" %>>Pending</option>
            <option <%= rs.getString("status").equals("Done") ? "selected" : "" %>>Done</option>
        </select><br>
        <input type="submit" value="Update Task">
    </form>
</body>
</html>
<% con.close(); %>

</body>
</html>