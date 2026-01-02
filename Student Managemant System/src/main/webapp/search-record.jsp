<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Result</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #acb6e5);
        min-height: 100vh;
    }

    .container {
        padding-top: 120px;
        display: flex;
        justify-content: center;
    }

    .card {
        background: white;
        padding: 30px;
        width: 480px;
        border-radius: 14px;
        box-shadow: 0 12px 30px rgba(0,0,0,0.25);
        animation: fadeIn 0.6s ease;
    }

    h2 {
        text-align: center;
        color: #2c3e50;
        margin-bottom: 20px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    table th, table td {
        padding: 12px;
        border: 1px solid #ddd;
    }

    table th {
        background: #1abc9c;
        color: white;
        text-align: left;
        width: 40%;
    }

    table td {
        color: #2980b9;
        font-weight: 600;
    }

    .error {
        color: #e74c3c;
        text-align: center;
        font-size: 18px;
        margin-bottom: 20px;
    }

    .actions {
        text-align: center;
    }

    .actions a {
        display: inline-block;
        margin: 8px;
        padding: 10px 20px;
        background: linear-gradient(90deg, #1abc9c, #16a085);
        color: white;
        text-decoration: none;
        border-radius: 8px;
        transition: 0.3s;
    }

    .actions a:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>

<body>

<div class="container">
<div class="card">

<%
String studentId = request.getParameter("sid");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection cn = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/jsp2?createDatabaseIfNotExist=true",
    "root",
    "@Abhi1122"
);

PreparedStatement ps =
    cn.prepareStatement("SELECT * FROM students WHERE sid=?");
ps.setString(1, studentId);

ResultSet rs = ps.executeQuery();

if (rs.next()) {
%>

<h2>Student Details</h2>

<table>
<tr>
    <th>Student ID</th>
    <td><%= rs.getString(1) %></td>
</tr>
<tr>
    <th>Name</th>
    <td><%= rs.getString(2) %></td>
</tr>
<tr>
    <th>Email</th>
    <td><%= rs.getString(3) %></td>
</tr>
<tr>
    <th>Age</th>
    <td><%= rs.getString(4) %></td>
</tr>
</table>

<div class="actions">
    <a href="search-form.jsp">Search Again</a>
    <a href="delete-confirm.jsp?sid=<%= rs.getString(1) %>">Delete Student</a>
</div>

<%
} else {
%>

<div class="error">
    Student record with ID <b><%= studentId %></b> not found ❌
</div>

<div class="actions">
    <a href="search-form.jsp">Search Again</a>
    <a href="home.jsp">Go Home</a>
</div>

<%
}
cn.close();
%>

</div>
</div>

</body>
</html>
