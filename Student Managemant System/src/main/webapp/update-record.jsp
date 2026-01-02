<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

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

    .box {
        background: white;
        padding: 35px;
        width: 450px;
        border-radius: 14px;
        text-align: center;
        box-shadow: 0 12px 30px rgba(0,0,0,0.25);
        animation: fadeIn 0.6s ease;
    }

    .success {
        color: #27ae60;
        font-size: 20px;
        margin-bottom: 20px;
    }

    .error {
        color: #e74c3c;
        font-size: 18px;
        margin-bottom: 20px;
    }

    .box a {
        display: inline-block;
        margin: 8px;
        padding: 10px 20px;
        background: linear-gradient(90deg,#1abc9c,#16a085);
        color: white;
        text-decoration: none;
        border-radius: 8px;
        transition: 0.3s;
        font-size: 14px;
    }

    .box a:hover {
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
<div class="box">

<%
String studentId   = request.getParameter("sid");
String studentName = request.getParameter("name");
String studentEmail= request.getParameter("email");
String studentAge  = request.getParameter("age");

Connection cn = null;
PreparedStatement ps = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    cn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/jsp2","root","@Abhi1122");

    ps = cn.prepareStatement(
        "UPDATE students SET name=?, email=?, age=? WHERE sid=?");

    ps.setString(1, studentName);
    ps.setString(2, studentEmail);
    ps.setString(3, studentAge);
    ps.setString(4, studentId);

    int result = ps.executeUpdate();

    if (result > 0) {
%>
        <div class="success">
            Student record updated successfully ✅
        </div>
<%
    } else {
%>
        <div class="error">
            Failed to update record ❌
        </div>
<%
    }

} catch (Exception e) {
%>
    <div class="error">
        Error: <%= e.getMessage() %>
    </div>
<%
} finally {
    try { if (ps != null) ps.close(); } catch(Exception e) {}
    try { if (cn != null) cn.close(); } catch(Exception e) {}
}
%>

<a href="edit-form.jsp">Edit Another Student</a>
<a href="showStudents.jsp">Show Students</a>
<a href="home.jsp">Go Home</a>

</div>
</div>

</body>
</html>
