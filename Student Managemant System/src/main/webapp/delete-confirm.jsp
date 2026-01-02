<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Confirm Delete</title>

<style>
    body {
        margin: 0;
        font-family: Segoe UI;
        background: linear-gradient(135deg,#74ebd5,#acb6e5);
        min-height: 100vh;
    }

    .container {
        padding-top: 120px;
        display: flex;
        justify-content: center;
    }

    .box {
        background: white;
        padding: 30px;
        width: 480px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    table th, table td {
        border: 1px solid #ddd;
        padding: 10px;
    }

    table th {
        background: #1abc9c;
        color: white;
    }

    .danger {
        background: #e74c3c;
        color: white;
        padding: 10px 18px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        margin-right: 10px;
    }

    .danger:hover {
        background: #c0392b;
    }

    .cancel {
        background: #7f8c8d;
        color: white;
        padding: 10px 18px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        text-decoration: none;
    }

    .cancel:hover {
        background: #616a6b;
    }
</style>
</head>

<body>

<div class="container">
<div class="box">

<%
String sid = request.getParameter("sid");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection cn = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/jsp2","root","@Abhi1122");

PreparedStatement ps =
    cn.prepareStatement("SELECT * FROM students WHERE sid=?");
ps.setString(1, sid);

ResultSet rs = ps.executeQuery();

if (rs.next()) {
%>

<h3>Are you sure you want to delete this student?</h3>

<table>
<tr><th>ID</th><td><%= rs.getString(1) %></td></tr>
<tr><th>Name</th><td><%= rs.getString(2) %></td></tr>
<tr><th>Email</th><td><%= rs.getString(3) %></td></tr>
<tr><th>Age</th><td><%= rs.getString(4) %></td></tr>
</table>

<form action="delete-record.jsp" method="post"
      onsubmit="return confirm('This action cannot be undone. Delete student?');">
    <input type="hidden" name="sid" value="<%= sid %>">

    <button class="danger">Confirm Delete</button>
    <a href="delete-form.jsp" class="cancel">Cancel</a>
</form>

<%
} else {
%>
    <p style="color:red">Student not found ❌</p>
<%
}
cn.close();
%>

</div>
</div>

</body>
</html>
