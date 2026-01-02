<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Result</title>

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
        width: 420px;
        border-radius: 12px;
        text-align: center;
        box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    }

    .success { color: green; font-size: 18px; }
    .error { color: red; font-size: 18px; }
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
    cn.prepareStatement("DELETE FROM students WHERE sid=?");
ps.setString(1, sid);

int result = ps.executeUpdate();

if (result > 0) {
%>
    <div class="success">Student deleted successfully ✅</div>
<%
} else {
%>
    <div class="error">Student not found ❌</div>
<%
}
cn.close();
%>

<br>
<a href="delete-form.jsp">Delete Another</a><br><br>
<a href="home.jsp">Go Home</a>

</div>
</div>

</body>
</html>
