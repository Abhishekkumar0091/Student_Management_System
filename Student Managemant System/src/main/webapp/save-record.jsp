<%@ include file="navbar.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Save Student</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #acb6e5);
        min-height: 100vh;
    }

    .container {
        padding-top: 120px;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .message-box {
        background: white;
        padding: 30px 40px;
        border-radius: 12px;
        width: 420px;
        text-align: center;
        box-shadow: 0 10px 30px rgba(0,0,0,0.25);
    }

    .success {
        color: #16a085;
        font-size: 20px;
        margin-bottom: 15px;
    }

    .error {
        color: #e74c3c;
        font-size: 18px;
        margin-bottom: 15px;
    }

    /* ✅ Buttons INSIDE message box only */
    .message-box a {
        display: inline-block;
        margin-top: 15px;
        padding: 8px 18px;
        background: linear-gradient(90deg, #1abc9c, #16a085);
        color: white;
        text-decoration: none;
        border-radius: 6px;
        transition: 0.3s;
    }

    .message-box a:hover {
        background: linear-gradient(90deg, #16a085, #1abc9c);
    }
</style>

</head>

<body>

<div class="container">

<div class="message-box">

<%
    String studentId = request.getParameter("sid");
    String studentName = request.getParameter("name");
    String studentEmail = request.getParameter("email");
    String studentAge = request.getParameter("age");

    Connection cn = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        cn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/jsp2?createDatabaseIfNotExist=true",
            "root",
            "@Abhi1122"
        );

        ps = cn.prepareStatement(
            "INSERT INTO students (sid, name, email, age) VALUES (?, ?, ?, ?)"
        );

        ps.setString(1, studentId);
        ps.setString(2, studentName);
        ps.setString(3, studentEmail);
        ps.setString(4, studentAge);

        int i = ps.executeUpdate();

        if (i > 0) {
%>
            <div class="success">Student record saved successfully ✅</div>
            <a href="insert-form.jsp">Insert Another Student</a>
            <br>
            <a href="home.jsp">Go to Home</a>
<%
        } else {
%>
            <div class="error">Failed to save student record ❌</div>
            <a href="insert-form.jsp">Try Again</a>
<%
        }

    } catch (Exception e) {
%>
        <div class="error">
            Error occurred: <%= e.getMessage() %>
        </div>
        <a href="insert-form.jsp">Go Back</a>
<%
    } finally {
        try { if (ps != null) ps.close(); } catch(Exception e) {}
        try { if (cn != null) cn.close(); } catch(Exception e) {}
    }
%>

</div>
</div>

</body>
</html>
