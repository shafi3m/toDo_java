<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, com.todo.controller.DBConnection" %>

<%
    // ✅ Get existing session
    session = request.getSession(false);
    if (session == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (int) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My To-Do List</title>
    
    <!-- ✅ Bootstrap CDN for styling -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
            padding: 40px;
        }
        .container {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        h2, h3 {
            color: #333;
        }
        table {
            margin-top: 20px;
        }
        a {
            text-decoration: none;
        }
        .btn {
            margin-right: 5px;
        }
    </style>
</head>

<body>
    <div class="container">
        <h2>Welcome, <%= userName %> 👋</h2>
        <div class="mb-3">
            <a href="logout" class="btn btn-danger btn-sm">Logout</a>
            <a href="addtask.jsp" class="btn btn-primary btn-sm">Add Task</a>
        </div>

        <h3>Your To-Do List</h3>

        <table class="table table-striped table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                try {
                    con = DBConnection.getConnection();
                    ps = con.prepareStatement("SELECT * FROM todos WHERE user_id=?");
                    ps.setInt(1, userId);
                    rs = ps.executeQuery();

                    boolean hasData = false;
                    while (rs.next()) {
                        hasData = true;
            %>
                        <tr>
                            <td><%= rs.getString("title") %></td>
                            <td><%= rs.getString("description") %></td>
                            <td><%= rs.getString("status") %></td>
                            <td>
                                <a href="edittask.jsp?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-warning">Edit</a>
                                <a href="deleteTask?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-danger">Delete</a>
                            </td>
                        </tr>
            <%
                    }

                    if (!hasData) {
            %>
                        <tr>
                            <td colspan="4" class="text-center text-muted">No tasks found. Add one!</td>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='4' class='text-danger'>Error loading tasks: " + e.getMessage() + "</td></tr>");
                    e.printStackTrace();
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (ps != null) ps.close(); } catch (Exception e) {}
                    try { if (con != null) con.close(); } catch (Exception e) {}
                }
            %>
            </tbody>
        </table>
    </div>

    <!-- Bootstrap JS for smooth UI (optional) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
