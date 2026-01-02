<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*"%>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, sans-serif;
        background: linear-gradient(135deg,#74ebd5,#acb6e5);
        min-height: 100vh;
    }

    .container {
        padding-top: 120px;
        display: flex;
        justify-content: center;
        align-items: center;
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
    }

    td {
        padding: 10px;
        font-size: 15px;
    }

    input {
        width: 100%;
        padding: 8px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input:focus {
        outline: none;
        border-color: #1abc9c;
        box-shadow: 0 0 6px rgba(26,188,156,0.6);
    }

    .btn {
        background: linear-gradient(90deg,#1abc9c,#16a085);
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 15px;
        transition: 0.3s;
    }

    .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    }

    .error {
        text-align: center;
        color: red;
        font-size: 18px;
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
    "jdbc:mysql://localhost:3306/jsp2","root","@Abhi1122");

PreparedStatement ps = cn.prepareStatement(
    "SELECT * FROM students WHERE sid=?");
ps.setString(1, studentId);

ResultSet rst = ps.executeQuery();

if (rst.next()) {
%>

<h2>Edit Student Record</h2>

<form action="update-record.jsp" method="post">
<table>
<tr>
    <td>Student ID</td>
    <td>
        <input type="text" name="sid"
               value="<%= rst.getString(1) %>" readonly>
    </td>
</tr>

<tr>
    <td>Student Name</td>
    <td>
        <input type="text" name="name"
               value="<%= rst.getString(2) %>" required>
    </td>
</tr>

<tr>
    <td>Email</td>
    <td>
        <input type="email" name="email"
               value="<%= rst.getString(3) %>" required>
    </td>
</tr>

<tr>
    <td>Age</td>
    <td>
        <input type="number" name="age"
               value="<%= rst.getString(4) %>" required>
    </td>
</tr>

<tr>
    <td colspan="2" align="right">
        <button class="btn">Update Record</button>
    </td>
</tr>
</table>
</form>

<%
} else {
%>
    <div class="error">
        Student record with ID <b><%= studentId %></b> not found ❌
    </div>
<%
}
cn.close();
%>

</div>
</div>

</body>
</html>
